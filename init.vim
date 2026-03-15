""""""""""""""""""
"Essential config"
""""""""""""""""""
set shm+=I
filetype plugin indent on
colorscheme morning 
hi Normal guibg=NONE
hi EndOfBuffer guibg=NONE
hi Constant guibg=NONE
hi QuickFixLine guibg=NONE guifg=NONE
hi TabLineFill gui=NONE guibg=#909090
hi LineNr guifg=#909090
"set guicursor=
set wildoptions=tagfile
set noshowcmd
set noruler
"set showtabline=2
inoremap <C-c> <Esc>
set nu
augroup numbertoggle
    autocmd!
    autocmd BufEnter,FocusGained,InsertLeave * set rnu
    autocmd BufLeave,FocusLost,InsertEnter * set nornu
augroup END

set laststatus=0
hi! link StatusLine Normal
hi! link StatusLineNC Normal
set statusline=%{repeat('─',winwidth('.'))}

" Return to latest position when opening files
autocmd BufReadPost *
     \ if line("'\"") > 0 && line("'\"") <= line("$") |
     \   exe "normal! g`\"" |
     \ endif

"""""""""""""""
"Plugin config"
"""""""""""""""
let mapleader = " "
call plug#begin()
"Plug 'neomake/neomake'
Plug 'cyuria/build.nvim'
Plug 'windwp/nvim-autopairs'
Plug 'ibhagwan/fzf-lua'
Plug 'klen/nvim-config-local'
call plug#end()

"call neomake#configure#automake('w')
"let g:neomake_virtualtext_current_error = 0
"let g:neomake_echo_current_error = 0
"let g:neomake_place_signs = 0
"let g:neomake_open_list = 2

nnoremap <leader>m :make<Space>
"auto open quickfix after make, grep, etc
augroup quickfix
  autocmd!
  autocmd QuickFixCmdPost [^l]* cwindow
  autocmd QuickFixCmdPost l* lwindow
augroup END
nnoremap <leader>co :cope<CR>
nnoremap <leader>cd :ccl<CR>

nnoremap <leader>pf :call Fmt('%!')<Left><Left>
"retain screen position after executing command 
func! Fmt(cmd)
  try
    let l:win_view = winsaveview()
    silent! exe 'keepjumps ' . a:cmd
  finally
    call winrestview(l:win_view)
  endtry
endfunc

nnoremap <C-h> :bp<CR>
nnoremap <C-l> :bn<CR>
nnoremap <leader>fb :FzfLua buffers<CR>
nnoremap <leader>ff :FzfLua files<CR>
nnoremap <leader>fc :FzfLua commands<CR>
nnoremap <leader>fg :FzfLua live_grep<CR>
nnoremap <leader>fG :FzfLua grep<CR>
"nnoremap <leader>fl :FzfLua lgrep_loclist<CR>
"nnoremap <leader>fq :FzfLua lgrep_quickfix<CR>
nnoremap <leader>fp :FzfLua grep_project<CR>
nnoremap <leader>gf :FzfLua git_files<CR>
nnoremap <leader>gs :FzfLua git_status<CR>
nnoremap <leader>gc :FzfLua git_commits<CR>
nnoremap <leader>gb :FzfLua git_branches<CR>

lua << EOF
--require("fzf-lua").setup {}
require("nvim-autopairs").setup {}
require('build').setup {}
require('config-local').setup {
	-- Config file patterns to load (lua supported)
	config_files = { ".nvim.lua", ".nvim.vim", ".nvimrc", ".exrc" },
	-- Where the plugin keeps files data
	hashfile = vim.fn.stdpath("data") .. "/config-local",

	autocommands_create = true,
	commands_create = true,    
	silent = false,
	lookup_parents = true,
}
EOF
