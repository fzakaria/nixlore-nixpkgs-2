From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Tue, 13 Jul 2021 02:54:57 +0000
Message-ID: <130063.c878737533@nixpkgs.nixlore.dev>
In-Reply-To: <130063@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#issuecomment-878737533
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130063` at 6891ec11 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python39Packages.batchspawner <https://gist.github.com/62f8ac464ab3328f1531dcd8679ee28a>
- python39Packages.dockerspawner <https://gist.github.com/bf231fd1d4e439c5967c96d0e5e2963f>
- python39Packages.jupyterhub <https://gist.github.com/f65cb51d33920bd161e8715308e50836>
- python39Packages.jupyterhub-ldapauthenticator <https://gist.github.com/4332591767fa33a74446952bdbb75173>
- python39Packages.jupyterhub-systemdspawner <https://gist.github.com/bb17669544b4ddd1ac44b8f3418fbbfe>
- python39Packages.jupyterhub-tmpauthenticator <https://gist.github.com/cd909c3da2cbd5d8741abc9164adddef>
- python39Packages.oauthenticator <https://gist.github.com/b15997a531a5ebefb7be0ed49df76f67>

  1 package skipped due to time constraints:

- lumo

  11 packages built successfully:

- parity-ui
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- teleprompter
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.vadimcn.vscode-lldb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130063` at 6891ec11 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python39Packages.batchspawner <https://gist.github.com/34fdcb10bd669339f43e49dff16e303f>
- python39Packages.dockerspawner <https://gist.github.com/e7496dcde0b8821bacee9d520b75e5a4>
- python39Packages.jupyterhub <https://gist.github.com/25a5df238fd5fd37e6e7c9fd1a294954>
- python39Packages.jupyterhub-ldapauthenticator <https://gist.github.com/d3ea86f9c9c020f1b94f139d6ac96f98>
- python39Packages.jupyterhub-systemdspawner <https://gist.github.com/02baf4e8f54b5710174a14abc5819787>
- python39Packages.jupyterhub-tmpauthenticator <https://gist.github.com/05bb4f32b612a2dc1942ce51b3ee564a>
- python39Packages.oauthenticator <https://gist.github.com/12d246ec2b5f6438ff6a4a499d9f50ac>

  1 package skipped due to time constraints:

- lumo

  35 packages built successfully:

- balanceofsatoshis
- bitwarden-cli
- castnow
- create-cycle-app
- epgstation
- hyperspace-cli
- joplin
- mirakurun
- netlify-cli
- parity-ui
- pulp
- pyright
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- redoc-cli
- slack
- teams
- teleprompter
- thelounge
- timedoctor
- vimPlugins.coc-clangd
- vimPlugins.coc-explorer
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-stylelint
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb

  39 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:66207:5:
```
      |
66207 |     version = "1.17.1";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:69006:5:
```
      |
69006 |     version = "10.6.1";
      |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

nodePackages.node-pre-gyp is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:69727:5:
```
      |
69727 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:103174:5:
```
       |
103174 |     version = "15.0.0";
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:103505:5:
```
       |
103505 |     version = "1.1.156";
       |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:103427:5:
```
       |
103427 |     meta = {
       |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/node-packages/node-env.nix:409:14:
```
    |
409 |       inherit dontNpmInstall preRebuild unpackPhase buildPhase;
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

`installPhase` should probably contain `runHook preInstall`.

Near pkgs/development/node-packages/node-env.nix:416:7:
```
    |
416 |       installPhase = ''
    |       ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:95462:5:
```
      |
95462 |     version = "3.6.0";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:105764:5:
```
       |
105764 |     version = "0.12.1";
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:103511:5:
```
       |
103511 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:106077:5:
```
       |
106077 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:71123:5:
```
      |
71123 |     meta = {
      |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/node-packages/default.nix:81:7:
```
   |
81 |       meta.mainProgram = "bw";
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:75609:5:
```
      |
75609 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:114223:5:
```
       |
114223 |     meta = {
       |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

nodePackages.node-gyp-build is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:95995:5:
```
      |
95995 |     version = "4.2.1";
      |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:97970:5:
```
      |
97970 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:75454:5:
```
      |
75454 |     version = "5.0.0";
      |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/node-packages/node-packages.nix:3:46:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                              ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:95729:5:
```
      |
95729 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:113788:5:
```
       |
113788 |     version = "4.2.0";
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:66847:5:
```
      |
66847 |     meta = {
      |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:89447:5:
```
      |
89447 |     version = "2.1.2";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:70712:5:
```
      |
70712 |     version = "0.6.0";
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:90153:5:
```
      |
90153 |     meta = {
      |     ^
```
- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/default.nix:81:7:
```
   |
81 |       meta.mainProgram = "bw";
   |       ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:66354:5:
```
      |
66354 |     version = "1.5.1";
      |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
