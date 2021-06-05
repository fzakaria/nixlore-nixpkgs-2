From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Some more neovim compe plugins
Date: Sat, 05 Jun 2021 17:58:41 +0000
Message-ID: <125825.c855274366@nixpkgs.nixlore.dev>
In-Reply-To: <125825@nixpkgs.nixlore.dev>
References: <125825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125825#issuecomment-855274366
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125825` at b752b53d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/bcb8557e083b2e659906aeb5cf4d5def>

  3 packages built successfully:

- spacevim
- vimHugeX (vim_configurable)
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

Result of `nixpkgs-review pr 125825` at b752b53d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/84c2ca672ae5e8c1ada674f061e2adf4>

  130 packages built successfully:

- spacevim
- vimHugeX (vim_configurable)
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.ale
- vimPlugins.aniseed
- vimPlugins.ansible-vim
- vimPlugins.aurora
- vimPlugins.auto-session
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.ci_dark
- vimPlugins.coc-fzf
- vimPlugins.coc-nvim
- vimPlugins.compe-latex-symbols
- vimPlugins.compe-tmux
- vimPlugins.compe-zsh
- vimPlugins.completion-buffers
- vimPlugins.completion-nvim
- vimPlugins.completion-tabnine
- vimPlugins.completion-treesitter
- vimPlugins.conjure
- vimPlugins.context_filetype-vim
- vimPlugins.defx-nvim
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.diffview-nvim
- vimPlugins.dracula-vim
- vimPlugins.echodoc-vim
- vimPlugins.friendly-snippets
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.hop-nvim
- vimPlugins.lean-vim
- vimPlugins.lens-vim
- vimPlugins.lightline-vim
- vimPlugins.lsp_signature-nvim
- vimPlugins.lush-nvim
- vimPlugins.minimap-vim
- vimPlugins.mkdx
- vimPlugins.ncm2-neosnippet
- vimPlugins.neogit
- vimPlugins.neomake
- vimPlugins.neosnippet-vim
- vimPlugins.neovim-fuzzy
- vimPlugins.nerdcommenter
- vimPlugins.nerdtree-git-plugin
- vimPlugins.nnn-vim
- vimPlugins.nord-nvim
- vimPlugins.nvcode-color-schemes-vim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bqf
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-gdb
- vimPlugins.nvim-highlite
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.nvim-ts-rainbow
- vimPlugins.one-nvim
- vimPlugins.onedark-vim
- vimPlugins.packer-nvim
- vimPlugins.playground
- vimPlugins.plenary-nvim
- vimPlugins.psc-ide-vim
- vimPlugins.registers-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.scrollbar-nvim
- vimPlugins.sonokai
- vimPlugins.srcery-vim
- vimPlugins.stan-vim
- vimPlugins.swift-vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.trouble-nvim
- vimPlugins.undotree
- vimPlugins.vim-addon-xdebug
- vimPlugins.vim-airline
- vimPlugins.vim-android
- vimPlugins.vim-bazel
- vimPlugins.vim-codefmt
- vimPlugins.vim-css-color
- vimPlugins.vim-dadbod
- vimPlugins.vim-dadbod-completion
- vimPlugins.vim-dirdiff
- vimPlugins.vim-fugitive
- vimPlugins.vim-gist
- vimPlugins.vim-gitgutter
- vimPlugins.vim-go
- vimPlugins.vim-gruvbox8
- vimPlugins.vim-hcl
- vimPlugins.vim-html-template-literals
- vimPlugins.vim-illuminate
- vimPlugins.vim-lsp
- vimPlugins.vim-maktaba
- vimPlugins.vim-matchup
- vimPlugins.vim-nix
- vimPlugins.vim-polyglot
- vimPlugins.vim-rails
- vimPlugins.vim-snipmate
- vimPlugins.vim-startuptime
- vimPlugins.vim-table-mode
- vimPlugins.vim-tmux-navigator
- vimPlugins.vim-tpipeline
- vimPlugins.vim-ultest
- vimPlugins.vim-visual-multi
- vimPlugins.vim-vsnip
- vimPlugins.vim-wordmotion
- vimPlugins.vim-xtabline
- vimPlugins.vimtex
- vimPlugins.vista-vim
- vimPlugins.webapi-vim
- vimPlugins.which-key-nvim
- vimPlugins.yats-vim
- vimacs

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
