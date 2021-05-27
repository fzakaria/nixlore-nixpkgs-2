From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add vim-ultest
Date: Thu, 27 May 2021 21:50:38 +0000
Message-ID: <124694.c849965397@nixpkgs.nixlore.dev>
In-Reply-To: <124694@nixpkgs.nixlore.dev>
References: <124694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124694#issuecomment-849965397
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124694` at 9c6a4fab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/68f635029bbe12fe1bce132edcd699d6>

  7 packages built successfully:

- gnvim
- neovim-qt
- neovim-remote
- nvimpager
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

Result of `nixpkgs-review pr 124694` at 9c6a4fab run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- vimPlugins.vim-clap <https://gist.github.com/ff4ea26cb514e9446088e6fb8b3dbbae>
- vimPlugins.vim-colorschemes <https://gist.github.com/8fd943db1fb0976afc6c7b27c8a266e0>

  86 packages built successfully:

- gnvim
- neovim-qt
- neovim-remote
- nvimpager
- spacevim
- vimPlugins.LeaderF
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.ansible-vim
- vimPlugins.auto-session
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.completion-treesitter
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-lsp
- vimPlugins.deoplete-nvim
- vimPlugins.fern-vim
- vimPlugins.friendly-snippets
- vimPlugins.fzf-lsp-nvim
- vimPlugins.fzf-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.gv-vim
- vimPlugins.lf-vim
- vimPlugins.lightline-vim
- vimPlugins.lsp_signature-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lush-nvim
- vimPlugins.neomake
- vimPlugins.neoterm
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-gdb
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-lsputils
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-context
- vimPlugins.nvim-treesitter-pyfold
- vimPlugins.nvim-ts-rainbow
- vimPlugins.onedark-vim
- vimPlugins.packer-nvim
- vimPlugins.pears-nvim
- vimPlugins.registers-nvim
- vimPlugins.sideways-vim
- vimPlugins.srcery-vim
- vimPlugins.stan-vim
- vimPlugins.tagbar
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.tender-vim
- vimPlugins.todo-comments-nvim
- vimPlugins.trouble-nvim
- vimPlugins.unicode-vim
- vimPlugins.vim-airline
- vimPlugins.vim-android
- vimPlugins.vim-autoformat
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-git
- vimPlugins.vim-gitgutter
- vimPlugins.vim-go
- vimPlugins.vim-javascript
- vimPlugins.vim-ninja-feet
- vimPlugins.vim-rails
- vimPlugins.vim-test
- vimPlugins.vim-ultest
- vimPlugins.vim-visual-multi
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vimux
- vimPlugins.which-key-nvim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
