From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.lsp-rooter-nvim: init at 2021-05-25
Date: Sun, 11 Jul 2021 23:34:26 +0000
Message-ID: <129973.c877878798@nixpkgs.nixlore.dev>
In-Reply-To: <129973@nixpkgs.nixlore.dev>
References: <129973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129973#issuecomment-877878798
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129973` at dd2293c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/b91d6a9a9d60c6b25f08aca0226498ad>

  2 packages built successfully:

- spacevim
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

Result of `nixpkgs-review pr 129973` at dd2293c1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/276ecf9c2ced5a8260968ce6c880d34d>

  55 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.ale
- vimPlugins.awesome-vim-colorschemes
- vimPlugins.chadtree
- vimPlugins.compe-tmux
- vimPlugins.completion-treesitter
- vimPlugins.denite-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.edge
- vimPlugins.ferret
- vimPlugins.lf-vim
- vimPlugins.lsp-rooter-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.minimap-vim
- vimPlugins.neogit
- vimPlugins.neorg
- vimPlugins.nord-nvim
- vimPlugins.nord-vim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bqf
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-ts-rainbow
- vimPlugins.onedark-vim
- vimPlugins.packer-nvim
- vimPlugins.playground
- vimPlugins.presence-nvim
- vimPlugins.registers-nvim
- vimPlugins.sonokai
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.todo-comments-nvim
- vimPlugins.vim-airline
- vimPlugins.vim-android
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-git
- vimPlugins.vim-move
- vimPlugins.vim-sneak
- vimPlugins.vim-snippets
- vimPlugins.vim-terraform
- vimPlugins.vim-visual-multi
- vimPlugins.vimtex
- vimPlugins.yats-vim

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
