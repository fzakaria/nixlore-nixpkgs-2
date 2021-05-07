From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add slimv
Date: Fri, 07 May 2021 23:10:09 +0000
Message-ID: <122115.c834849888@nixpkgs.nixlore.dev>
In-Reply-To: <122115@nixpkgs.nixlore.dev>
References: <122115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122115#issuecomment-834849888
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122115` at f31e84d5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/9aa7a2627c11ac6d069b5faca59d5a8e>

  3 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.telescope-fzy-native-nvim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122115` at f31e84d5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/2b2c788393dae62b7cb5220c2abc0111>

  99 packages built successfully:

- spacevim
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.asyncomplete-vim
- vimPlugins.auto-session
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.coc-lua
- vimPlugins.coc-nvim
- vimPlugins.completion-treesitter
- vimPlugins.csv-vim
- vimPlugins.defx-nvim
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.fern-vim
- vimPlugins.friendly-snippets
- vimPlugins.fzf-vim
- vimPlugins.git-messenger-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-community
- vimPlugins.gruvbox-nvim
- vimPlugins.lf-vim
- vimPlugins.lightline-ale
- vimPlugins.lsp-colors-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lush-nvim
- vimPlugins.mkdx
- vimPlugins.neosnippet-snippets
- vimPlugins.nerdcommenter
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-gdb
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-context
- vimPlugins.nvim-treesitter-refactor
- vimPlugins.nvim-ts-rainbow
- vimPlugins.one-nvim
- vimPlugins.onedark-vim
- vimPlugins.packer-nvim
- vimPlugins.playground
- vimPlugins.plenary-nvim
- vimPlugins.rnvimr
- vimPlugins.rust-tools-nvim
- vimPlugins.sideways-vim
- vimPlugins.slimv
- vimPlugins.sonokai
- vimPlugins.supertab
- vimPlugins.swift-vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.vim-airline
- vimPlugins.vim-airline-themes
- vimPlugins.vim-autoformat
- vimPlugins.vim-beancount
- vimPlugins.vim-css-color
- vimPlugins.vim-dadbod
- vimPlugins.vim-floaterm
- vimPlugins.vim-flog
- vimPlugins.vim-fugitive
- vimPlugins.vim-git
- vimPlugins.vim-go
- vimPlugins.vim-gruvbox8
- vimPlugins.vim-jsdoc
- vimPlugins.vim-lsp
- vimPlugins.vim-lsp-cxx-highlight
- vimPlugins.vim-matchup
- vimPlugins.vim-monokai
- vimPlugins.vim-pandoc
- vimPlugins.vim-plug
- vimPlugins.vim-signify
- vimPlugins.vim-startuptime
- vimPlugins.vim-table-mode
- vimPlugins.vim-wayland-clipboard
- vimPlugins.vim-which-key
- vimPlugins.vimsence
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vimux
- vimPlugins.which-key-nvim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
