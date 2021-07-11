From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.feline-nvim: init at 2021-07-11
Date: Sun, 11 Jul 2021 23:35:35 +0000
Message-ID: <129974.c877878945@nixpkgs.nixlore.dev>
In-Reply-To: <129974@nixpkgs.nixlore.dev>
References: <129974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129974#issuecomment-877878945
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129974` at 50ed2bee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/6aed9ecf729802ad181f31f57b94a265>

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

Result of `nixpkgs-review pr 129974` at 50ed2bee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/ee4fef1737bda3246141c84d222cc776>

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
- vimPlugins.feline-nvim
- vimPlugins.ferret
- vimPlugins.lf-vim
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
