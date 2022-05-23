From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beancount-language-server: refactor -> 1.1.1
Date: Mon, 23 May 2022 12:01:54 +0000
Message-ID: <171766.c1134584102@nixpkgs.nixlore.dev>
In-Reply-To: <171766@nixpkgs.nixlore.dev>
References: <171766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171766#issuecomment-1134584102
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 171766` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- teleprompter
- timedoctor

  1 package failed to build and already failed to build on hydra master:

- cinnamon.xreader: log was empty

47 packages built:

- balanceofsatoshis
- beancount-language-server
- bitwarden-cli
- castnow
- code-server
- commitlint
- create-cycle-app
- deltachat-desktop
- epgstation
- fast-cli
- flexoptix-app
- google-clasp
- grafana-image-renderer
- hyperspace-cli
- joplin
- morgen
- postcss-cli
- pyright
- redoc-cli
- reveal-md
- sage
- sageWithDoc
- shout
- slack
- teams
- theLoungePlugins.plugins.closepms
- theLoungePlugins.plugins.giphy
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark
- thelounge
- uppy-companion
- vimPlugins.coc-git
- vimPlugins.coc-lists
- vimPlugins.coc-metals
- vimPlugins.coc-pyright
- vimPlugins.coc-stylelint
- vscode
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wasm-text-gen
- whalebird
- zx

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

balanceofsatoshis:

got build log for '/nix/store/mi7zw394njgh0q6nmp9qn953n3vlxpyr-balanceofsatoshis-12.8.4' from 'daemon'
When evaluating attribute ‘balanceofsatoshis’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-env.nix:472:7:
```
    |
472 |       meta = {
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:412:7:
```
    |
412 |       name = "${name}${if version == null then "" else "-${version}"}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:80349:5:
```
      |
80349 |     version = "12.8.4";
      |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: build-tools-in-build-inputs
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:413:7:
```
    |
413 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: attribute-typo
A likely typo in the `preRebuild` argument was found, did you mean `postBuild`?

Near pkgs/development/node-packages/node-env.nix:421:14:
```
    |
421 |       inherit dontNpmInstall preRebuild unpackPhase buildPhase;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unused-argument
Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/node-packages/node-packages.nix:3:46:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                              ^
```
warning: unused-argument
Unused argument: `lib`.
Near pkgs/development/node-packages/node-packages.nix:3:54:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                                      ^
```
