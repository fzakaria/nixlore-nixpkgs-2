From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-06-07 -> 2021-06-21 and fix the extension
Date: Mon, 21 Jun 2021 19:25:53 +0000
Message-ID: <127708.c865287127@nixpkgs.nixlore.dev>
In-Reply-To: <127708@nixpkgs.nixlore.dev>
References: <127708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127708#issuecomment-865287127
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127708` at c0ff5f85 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- iosevka
- lumo

  9 packages built successfully:

- nixos-install-tools
- parity-ui
- rust-analyzer
- rust-analyzer-unwrapped
- teleprompter
- vimPlugins.YouCompleteMe
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.vadimcn.vscode-lldb
- ycmd

--------

Result of `nixpkgs-review pr 127708` at c0ff5f85 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- netlify-cli <https://gist.github.com/6918f646e9e5da7b0af874c5d66f58fd>

  4 packages skipped due to time constraints:

- iosevka
- lumo
- sage
- sageWithDoc

  42 packages built successfully:

- antora
- balanceofsatoshis
- castnow
- create-cycle-app
- epgstation
- gtop
- imgbrd-grabber
- joplin
- mirakurun
- nixos-install-tools
- parity-ui
- pm2
- postcss-cli
- pyright
- redoc-cli
- rust-analyzer
- rust-analyzer-unwrapped
- slack
- teleprompter
- thelounge
- timedoctor
- vimPlugins.YouCompleteMe
- vimPlugins.coc-explorer
- vimPlugins.coc-git
- vimPlugins.coc-html
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-solargraph
- vimPlugins.coc-stylelint
- vimPlugins.coc-texlab
- vimPlugins.coc-tslint
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- wasm-text-gen
- yaml-language-server
- ycmd

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/node-packages/node-packages.nix:3:46:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/node-packages/node-packages.nix:3:54:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                                      ^
```
- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
