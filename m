From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vscode-lldb: 1.6.5 -> 1.6.7
Date: Tue, 21 Sep 2021 20:21:42 +0000
Message-ID: <138826.c924354678@nixpkgs.nixlore.dev>
In-Reply-To: <138826@nixpkgs.nixlore.dev>
References: <138826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138826#issuecomment-924354678
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138826` at 58371e54 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- hyperspace-cli <https://gist.github.com/cdd5452cc00b0fae37b5b1a26c093a1c>
- imgbrd-grabber <https://gist.github.com/f26e5c5938820203fa9e39b386d7d09d>
- netlify-cli <https://gist.github.com/5cbef88c43d029d398db1b1a5da6c7b1>

  4 packages skipped due to time constraints:

- emojione
- iosevka
- lumo
- timedoctor

  73 packages built successfully:

- antora
- balanceofsatoshis
- bat-extras.prettybat
- bitwarden-cli
- castnow
- commitlint
- create-cycle-app
- deltachat-desktop
- discourse
- discourseAllPlugins
- epgstation
- fast-cli
- flexoptix-app
- flood
- fx
- gtop
- image_optim
- joplin
- matrix-appservice-irc
- mx-puppet-discord
- n8n
- nixos-install-tools
- parity-ui
- pm2
- postcss-cli
- pyright
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- redoc-cli
- shepherd
- slack
- spacegun
- teams
- teck-programmer
- teleprompter
- thelounge
- vimPlugins.YouCompleteMe
- vimPlugins.coc-clangd
- vimPlugins.coc-cmake
- vimPlugins.coc-explorer
- vimPlugins.coc-go
- vimPlugins.coc-html
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-stylelint
- vimPlugins.coc-tslint
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vscode
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wasm-text-gen
- yaml-language-server
- ycmd
- zx

  6 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:34:14:
```
   |
34 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:54:15:
```
   |
54 |   patches = [ ./cmake-build-extension-only.patch ];
   |               ^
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

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:34:14:
```
   |
34 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/node-packages/node-packages.nix:3:54:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                                      ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138826` at 58371e54 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- fast-cli <https://gist.github.com/96b43f8a718451eec578e6538e0f70fa>
- hyperspace-cli <https://gist.github.com/4916380311bc97e94e8c8a02a433512d>
- joplin <https://gist.github.com/a638d378771315bba43c80791f26f08c>
- netlify-cli <https://gist.github.com/edc4e37bc5c8218dbba9290d18b84a0e>

  2 packages skipped due to time constraints:

- iosevka
- lumo

  49 packages built successfully:

- antora
- balanceofsatoshis
- bat-extras.prettybat
- bitwarden-cli
- castnow
- commitlint
- create-cycle-app
- deltachat-desktop
- discourse
- discourseAllPlugins
- epgstation
- flood
- fx
- gtop
- matrix-appservice-irc
- mx-puppet-discord
- nixos-install-tools
- parity-ui
- pm2
- postcss-cli
- pyright
- redoc-cli
- shepherd
- spacegun
- teck-programmer
- teleprompter
- thelounge
- vimPlugins.YouCompleteMe
- vimPlugins.coc-clangd
- vimPlugins.coc-cmake
- vimPlugins.coc-explorer
- vimPlugins.coc-go
- vimPlugins.coc-html
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-stylelint
- vimPlugins.coc-tslint
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vscode
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.vadimcn.vscode-lldb
- vscode-with-extensions
- vscodium
- wasm-text-gen
- yaml-language-server
- ycmd
- zx

  6 suggestions:

- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:54:15:
```
   |
54 |   patches = [ ./cmake-build-extension-only.patch ];
   |               ^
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

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:34:14:
```
   |
34 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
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
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:34:14:
```
   |
34 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
