From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partial revert "Convert phases that contain ":" to dont* = true"
Date: Thu, 05 Aug 2021 06:58:16 +0000
Message-ID: <132734.c893215203@nixpkgs.nixlore.dev>
In-Reply-To: <132734@nixpkgs.nixlore.dev>
References: <132734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132734#issuecomment-893215203
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132734` at 4fa402db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.coc-imselect <https://gist.github.com/950e8155f0dc24d196bc4a3d7f3ecc95>

  45 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.coc-clangd
- vimPlugins.coc-cmake
- vimPlugins.coc-css
- vimPlugins.coc-diagnostic
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-markdownlint
- vimPlugins.coc-metals
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-python
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
- vimPlugins.coc-tslint
- vimPlugins.coc-tslint-plugin
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.vim-clap
- vimPlugins.vim-hexokinase

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132734` at e5cb1134 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.coc-imselect <https://gist.github.com/3211661b14a1da2f385b0221bacd2c8a>

  877 packages skipped due to time constraints:

- spacevim
- tests.vim.test_vim_with_custom_plugin
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_pathogen
- tests.vim.test_vim_with_vim_nix_using_plug
- tests.vim.test_vim_with_vim_nix_using_vam
- tests.vim.vim_with_vim2nix
- vimPlugins.BetterLua-vim
- vimPlugins.BufOnly-vim
- vimPlugins.CheckAttach
- ...

  18 packages built successfully:

- vimPlugins.LanguageClient-neovim
- vimPlugins.YouCompleteMe
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.fzf-vim
- vimPlugins.fzfWrapper
- vimPlugins.himalaya-vim
- vimPlugins.jedi-vim
- vimPlugins.meson
- vimPlugins.skim
- vimPlugins.sved
- vimPlugins.vCoolor-vim
- vimPlugins.vim-addon-manager
- vimPlugins.vim-nix
- vimPlugins.vim2nix
- vimPlugins.vimacs
- vimPlugins.vimsence
- vimacs

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
