From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim, neovimUtils, neovim-qt: drop python2 support
Date: Sun, 02 May 2021 17:12:00 +0000
Message-ID: <121339.c830840716@nixpkgs.nixlore.dev>
In-Reply-To: <121339@nixpkgs.nixlore.dev>
References: <121339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121339#issuecomment-830840716
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully this is just me doing it wrong, but I can't seem to get this to work in my home-manager config.
```nix
{
  programs.neovim = {
    enable = true;
    package = (import (builtins.fetchTarball {
      url =
        "https://github.com/mweinelt/nixpkgs/archive/b91ddf1960e1c825a9bcddcbfa67d4eae0e1b971.tar.gz";
      sha256 = "0jdw4j0r6fkqhqaac5gr4i5nq35pm49wh98idzckrzhsg5h1b7yn";
    }) { config = { allowUnfree = true; }; }).neovim-unwrapped;
    extraConfig = ''
      if (has("nvim"))
        "For Neovim 0.1.3 and 0.1.4 < https://github.com/neovim/neovim/pull/2198 >
        let $NVIM_TUI_ENABLE_TRUE_COLOR=1
      endif

      "For Neovim > 0.1.5 and Vim > patch 7.4.1799 < https://github.com/vim/vim/commit/61be73bb0f965a895bfb064ea3e55476ac175162 >
      "Based on Vim patch 7.4.1770 (`guicolors` option) < https://github.com/vim/vim/commit/8a633e3427b47286869aa4b96f2bfc1fe65b25cd >
      " < https://github.com/neovim/neovim/wiki/Following-HEAD#20160511 >
      if (has("termguicolors"))
        set termguicolors
      endif

      filetype plugin indent on
      syntax on
      set tabstop=4 shiftwidth=4 expandtab
      set clipboard+=unnamedplus
    '';
    extraPython3Packages = (ps: with ps; [ black isort pylint ]);
    plugins = with pkgs.vimPlugins; [
      vim-nix
      coc-nvim
      coc-css
      coc-explorer
      coc-git
      coc-go
      coc-html
      coc-json
      coc-prettier
      coc-pyright
      coc-rust-analyzer
      coc-tsserver
      coc-yaml
      {
        plugin = vim-autoformat;
        # https://github.com/Chiel92/vim-autoformat/blob/master/plugin/defaults.vim
        config = ''
          let g:formatters_javascript = ['prettier']
          let g:formatters_json = ['prettier']
          let g:formatters_python = ['black']
          let g:formatters_typescript = ['prettier']
          let g:formatters_yaml = ['prettier']
        '';
      }
      {
        plugin = vim-one;
        config = ''
          set background=dark
          colorscheme one
        '';
      }
      vim-lastplace
    ];
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;
    withNodeJs = true;
    withPython3 = true;
  };
}
```
I still end up with:
```text
unpacking channels...
error: pynvim-0.4.3 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
It seems it should be using the package from your branch since it checks the sha256.
