From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix neovim.override
Date: Sat, 29 May 2021 13:56:18 +0000
Message-ID: <124785.c850837745@nixpkgs.nixlore.dev>
In-Reply-To: <124785@nixpkgs.nixlore.dev>
References: <124785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124785#issuecomment-850837745
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had neovim configured through the `programs.neovim` module and I can confirm that it also broke the configuration.

My config is as follows:
```Nix
programs = {
    neovim = {
      enable = true;
      defaultEditor = true;
      configure = {
        packages.myVimPackage = with pkgs.vimPlugins; {
          start = [
            vim-airline
            vim-airline-themes
            vim-airline-clock
            # FixCursorHold missing
            # Fern missing
            # nerdfont
            # fern-renderer-nerdfont
            # fern-git-status
            # glyph-palette
            direnv-vim
            vim-fugitive
            vim-gitgutter
            vim-polyglot
            coc-nvim
            # coc-rust-analyzer
            # coc-clangd
            coc-java
            coc-vimtex
            vimtex
            vim-grammarous
            pear-tree
            tagbar
            vim-startify
            vim-crates
            # rust-doc missing
          ];

          opt = [
            onedark-vim
          ];
        };      
        
        # Missing the fern configs
        customRC = ''
          syntax on
          set termguicolors
          packadd! onedark-vim
          colorscheme onedark
          filetype plugin indent on
          set encoding=utf-8
          set title
          set number relativenumber
          set hidden

          augroup numbertoggle
            autocmd!
            autocmd BufEnter,FocusGained,InsertLeave,WinEnter * if &nu | set rnu   | endif
            autocmd BufLeave,FocusLost,InsertEnter,WinLeave   * if &nu | set nornu | endif
          augroup END

          au TermOpen * setlocal nonumber norelativenumber
          au BufEnter * if &buftype == 'terminal' | :startinsert | endif

                let g:vimtex_compiler_latexmk = {
                  \ 'options' : [
                  \    '-shell-escape',
                  \    '-verbose',
                  \    '-file-line-error',
                  \    '-synctex=1',
                  \    '-interaction=nonstopmode',
                  \ ],
                  \}

          let g:vimtex_view_method = 'zathura'

          let g:airline_powerline_fonts = 1
                let g:airline_theme='onedark'
                let g:airline_detect_modified=1
                let g:airline_detect_crypt=1
                let g:airline_detect_paste=1
                let g:airline_detect_spell=1
                let g:airline_detect_spelllang=1
                let g:airline_detect_iminsert=1
                let g:airline_inactive_collapse=1
                let g:airline#extensions#tabline#enabled = 1
                let g:airline#extensions#tabline#formatter = 'unique_tail_improved'
                let g:airline#extensions#clock#format = '%a %d/%m/%Y %H:%M'

          if has('nvim')
            autocmd BufRead Cargo.toml call crates#toggle()
          endif

          nmap <silent> <Leader>t :TagbarToggle<CR>
        '';
      };
};
```
