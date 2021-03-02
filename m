From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-io: depend on Security.framework on darwin
Date: Tue, 02 Mar 2021 22:49:44 +0000
Message-ID: <114814.c789280394@nixpkgs.nixlore.dev>
In-Reply-To: <114814@nixpkgs.nixlore.dev>
References: <114814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114814#issuecomment-789280394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114814` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- fusionInventory
- nix-exec
- nixui

  6 packages failed to build and already failed to build on hydra master:

- crystal2nix: log was empty
- haskellPackages.hercules-ci-agent: plain log <https://termbin.com/xp5x>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/165944f4f8615e09674d3fd7173b8234/raw/index.html>
- haskellPackages.update-nix-fetchgit: log was empty
- hercules-ci-agent: plain log <https://termbin.com/txl4>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/47491d9acdbca55bd21338d41070e867/raw/index.html>
- (nixUnstable): log was empty
- update-nix-fetchgit: log was empty

  3 packages failed to build and are new build failures:

- nix-update: log was empty
- nixFlakes: plain log <https://termbin.com/ytwr>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/e5b6f76b448e8706b2a29c189f6bd1ed/raw/index.html>
- nixpkgs-review: log was empty

42 packages built:

- aws-c-event-stream
- aws-c-io
- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- crate2nix
- dep2nix
- go2nix
- haskellPackages.cachix
- haskellPackages.nix-paths
- libnixxml
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-index
- nix-pin
- nix-plugins
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-update-source
- nixos-generators
- nixos-shell
- python37Packages.nix-kernel
- python37Packages.nixpkgs
- python37Packages.pythonix
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- vgo2nix
- vulnix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cachix:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:640:3:
```
    |
640 |   meta = { inherit homepage license platforms; }
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

crystal2nix:

warning: attribute-typo
A likely typo in `CRFLAGS` argument was found, did you mean `CFLAGS`?

Near pkgs/development/compilers/crystal/build-package.nix:57:3:
```
   |
57 |   CRFLAGS = lib.concatStringsSep " " defaultOptions;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unused-argument
Unused argument: `fetchgit`.
Near pkgs/development/compilers/crystal2nix/default.nix:1:25:
```
  |
1 | { lib, fetchFromGitHub, fetchgit, crystal, makeWrapper, nix-prefetch-git }:
  |                         ^
```
go2nix:

warning: attribute-typo
A likely typo in `allowGoReference` argument was found, did you mean `allowedReferences`?

Near pkgs/development/tools/go2nix/default.nix:35:3:
```
   |
35 |   allowGoReference = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md

haskellPackages.cachix:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:640:3:
```
    |
640 |   meta = { inherit homepage license platforms; }
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libnixxml:

warning: build-tools-in-build-inputs
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libnixxml/default.nix:14:3:
```
   |
14 |   buildInputs = [ pkg-config libxml2 gd.dev glib getopt libxslt nix ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: no-uri-literals
URI literals are deprecated.
Near pkgs/development/libraries/libnixxml/default.nix:22:16:
```
   |
22 |     homepage = https://github.com/svanderburg/libnixxml;
   |                ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md

nix-doc:

warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/package-management/nix-doc/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

nix-du:

warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/package-management/nix-du/default.nix:27:5:
```
   |
27 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

nix-plugins:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/nix-plugins/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

nix-prefetch-bzr:

warning: license-missing
Package is missing a license

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

nix-prefetch-cvs:

warning: license-missing
Package is missing a license

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

nix-prefetch-docker:

warning: license-missing
Package is missing a license

Near pkgs/build-support/docker/nix-prefetch-docker.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

nix-prefetch-git:

warning: license-missing
Package is missing a license

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

nix-prefetch-hg:

warning: license-missing
Package is missing a license

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

nix-prefetch-svn:

warning: license-missing
Package is missing a license

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

nix-serve:

warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/package-management/nix-serve/default.nix:42:5:
```
   |
42 |     license = licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

vgo2nix:

warning: attribute-typo
A likely typo in `allowGoReference` argument was found, did you mean `allowedReferences`?

Near pkgs/development/tools/vgo2nix/default.nix:26:3:
```
   |
26 |   allowGoReference = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
