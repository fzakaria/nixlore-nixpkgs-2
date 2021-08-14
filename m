From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-expand-expr: init at 2021-08-13
Date: Sat, 14 Aug 2021 12:48:31 +0000
Message-ID: <133844.c898890234@nixpkgs.nixlore.dev>
In-Reply-To: <133844@nixpkgs.nixlore.dev>
References: <133844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133844#issuecomment-898890234
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133844` at 54556f9e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- vimPlugins.telescope-fzf-native-nvim <https://gist.github.com/5fb6881705a2ff0723ea1ff38abb6f27>
- vimPlugins.telescope-fzy-native-nvim <https://gist.github.com/23e03664a0a2ead0a5703b37ea1cf42e>

  1 package built successfully:

- spacevim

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

Result of `nixpkgs-review pr 133844` at 0b2ff700 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- vimPlugins.telescope-frecency-nvim <https://gist.github.com/e4e19bd002af40a7bb62e38d6bb98582>
- vimPlugins.telescope-fzf-native-nvim <https://gist.github.com/2481479957c71086bb4d811aeb9b3b17>
- vimPlugins.telescope-fzf-writer-nvim <https://gist.github.com/9ca1bfa91f8d4a23d5a50564214f11d8>
- vimPlugins.telescope-fzy-native-nvim <https://gist.github.com/76523ab72d5f3b1587f9e601f4bbf676>
- vimPlugins.telescope-nvim <https://gist.github.com/f7d231e62d738e72f09d43cfa721b234>
- vimPlugins.telescope-symbols-nvim <https://gist.github.com/59ab301683a3269d2dc7078f87c66c0d>
- vimPlugins.telescope-z-nvim <https://gist.github.com/b674b53e389f6dbabb88c191da50b01d>

  44 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.aniseed
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.conjure
- vimPlugins.doki-theme-vim
- vimPlugins.echodoc-vim
- vimPlugins.fastfold
- vimPlugins.friendly-snippets
- vimPlugins.git-worktree-nvim
- vimPlugins.lexima-vim
- vimPlugins.lsp-rooter-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.neoterm
- vimPlugins.nerdtree
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-expand-expr
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-tree-lua
- vimPlugins.onedark-nvim
- vimPlugins.onedark-vim
- vimPlugins.sql-nvim
- vimPlugins.taskwiki
- vimPlugins.vim-devicons
- vimPlugins.vim-dispatch
- vimPlugins.vim-fugitive
- vimPlugins.vim-jsdoc
- vimPlugins.vim-kitty-navigator
- vimPlugins.vim-lastplace
- vimPlugins.vim-test
- vimPlugins.vim-tpipeline
- vimPlugins.vim-vsnip
- vimPlugins.vim-xtabline
- vimPlugins.vimtex
- vimPlugins.wilder-nvim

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
