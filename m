From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neon: init at 2021-07-30
Date: Mon, 30 Aug 2021 04:10:21 +0000
Message-ID: <136130.c908001031@nixpkgs.nixlore.dev>
In-Reply-To: <136130@nixpkgs.nixlore.dev>
References: <136130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136130#issuecomment-908001031
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136130` at 56463492 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-colorschemes <https://gist.github.com/8a5c8765f6c5957ce15c718b882ab943>

  110 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.ale
- vimPlugins.auto-session
- vimPlugins.bufferline-nvim
- vimPlugins.chadtree
- vimPlugins.cmp-buffer
- vimPlugins.cmp-calc
- vimPlugins.cmp-emoji
- vimPlugins.cmp-nvim-lsp
- vimPlugins.cmp-nvim-lua
- vimPlugins.cmp-path
- vimPlugins.cmp-vsnip
- vimPlugins.cmp_luasnip
- vimPlugins.coc-lua
- vimPlugins.compe-tmux
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.edge
- vimPlugins.feline-nvim
- vimPlugins.formatter-nvim
- vimPlugins.friendly-snippets
- vimPlugins.fugitive-gitlab-vim
- vimPlugins.gentoo-syntax
- vimPlugins.git-worktree-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-material
- vimPlugins.gruvbox-nvim
- vimPlugins.gv-vim
- vimPlugins.indent-blankline-nvim
- vimPlugins.kommentary
- vimPlugins.lightspeed-nvim
- vimPlugins.lir-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.lush-nvim
- vimPlugins.mattn-calendar-vim
- vimPlugins.minimap-vim
- vimPlugins.ncm2-ultisnips
- vimPlugins.neco-vim
- vimPlugins.neogit
- vimPlugins.neon
- vimPlugins.neorg
- vimPlugins.neoscroll-nvim
- vimPlugins.neovim-ayu
- vimPlugins.nterm-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-cmp
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-gps
- vimPlugins.nvim-highlite
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-notify
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-ts-rainbow
- vimPlugins.onedark-nvim
- vimPlugins.packer-nvim
- vimPlugins.refactoring-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.sonokai
- vimPlugins.sql-nvim
- vimPlugins.symbols-outline-nvim
- vimPlugins.tagbar
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.toggleterm-nvim
- vimPlugins.traces-vim
- vimPlugins.ultisnips
- vimPlugins.vim-android
- vimPlugins.vim-capslock
- vimPlugins.vim-clap
- vimPlugins.vim-dadbod-completion
- vimPlugins.vim-dadbod-ui
- vimPlugins.vim-elixir
- vimPlugins.vim-flog
- vimPlugins.vim-fugitive
- vimPlugins.vim-git
- vimPlugins.vim-jinja
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-mucomplete
- vimPlugins.vim-plug
- vimPlugins.vim-rhubarb
- vimPlugins.vim-sandwich
- vimPlugins.vim-snippets
- vimPlugins.vim-textobj-variable-segment
- vimPlugins.vim-tpipeline
- vimPlugins.vim-twiggy
- vimPlugins.vim-unimpaired
- vimPlugins.vim-wakatime
- vimPlugins.vimade
- vimPlugins.vimtex
- vimPlugins.wilder-nvim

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

Result of `nixpkgs-review pr 136130` at 56463492 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- spacevim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.vim-clap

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
