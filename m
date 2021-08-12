From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update
Date: Thu, 12 Aug 2021 07:38:03 +0000
Message-ID: <133572.c897417609@nixpkgs.nixlore.dev>
In-Reply-To: <133572@nixpkgs.nixlore.dev>
References: <133572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133572#issuecomment-897417609
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133572` at 0314b424 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  54 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.Coqtail
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.compe-tabnine
- vimPlugins.compe-tmux
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.edge
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-material
- vimPlugins.lf-vim
- vimPlugins.lh-vim-lib
- vimPlugins.lightspeed-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.neco-vim
- vimPlugins.neoformat
- vimPlugins.nnn-vim
- vimPlugins.nterm-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-dap
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.packer-nvim
- vimPlugins.presence-nvim
- vimPlugins.registers-nvim
- vimPlugins.sonokai
- vimPlugins.sql-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.unicode-vim
- vimPlugins.vim-airline
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-go
- vimPlugins.vim-matchup
- vimPlugins.vim-scala
- vimPlugins.vim-ultest
- vimPlugins.vimagit
- vimPlugins.vimtex
- vimPlugins.vimux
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
--------

Result of `nixpkgs-review pr 133572` at 0314b424 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- vimPlugins.telescope-fzf-native-nvim <https://gist.github.com/cb82e29d5757e30215bc106f65d84926>
- vimPlugins.telescope-fzy-native-nvim <https://gist.github.com/cd34d1d38f480bc70d7202b7613dc045>

  1 package built successfully:

- spacevim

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
