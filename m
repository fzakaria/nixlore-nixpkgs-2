From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balanceofsatoshis: init at 8.0.2
Date: Sun, 21 Mar 2021 17:11:39 +0000
Message-ID: <117125.c803625086@nixpkgs.nixlore.dev>
In-Reply-To: <117125@nixpkgs.nixlore.dev>
References: <117125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117125#issuecomment-803625086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117125` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- netlify-cli: log was empty

23 packages built:

- balanceofsatoshis
- bitwarden-cli
- castnow
- create-cycle-app
- epgstation
- etcher
- gtop
- joplin
- mastodon-bot
- mirakurun
- parity-ui
- redoc-cli
- slack (slack-dark)
- sloc
- teleprompter
- thelounge
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-stylelint
- vimPlugins.coc-vetur
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

balanceofsatoshis:

warning: attribute-typo
A likely typo in `preRebuild` argument was found, did you mean `postBuild`?

Near pkgs/development/node-packages/node-env.nix:409:14:
```
    |
409 |       inherit dontNpmInstall preRebuild unpackPhase buildPhase;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:65645:5:
```
      |
65645 |     meta = {
      |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: build-tools-in-build-inputs
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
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
