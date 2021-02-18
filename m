From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncompress: split "name" in "pname" and "version"
Date: Thu, 18 Feb 2021 21:52:14 +0000
Message-ID: <113626.c781658329@nixpkgs.nixlore.dev>
In-Reply-To: <113626@nixpkgs.nixlore.dev>
References: <113626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113626#issuecomment-781658329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113626` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages built:

- cdesktopenv
- ncompress
- python37Packages.binwalk
- python37Packages.binwalk-full
- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cdesktopenv:

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cdesktopenv/default.nix:77:5:
```
   |
77 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
tcl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/cdesktopenv/default.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/desktops/cdesktopenv/default.nix:67:3:
```
   |
67 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `libredirect`.
Near pkgs/desktops/cdesktopenv/default.nix:5:21:
```
  |
5 | , autoPatchelfHook, libredirect, makeWrapper, xset, xrdb, fakeroot
  |                     ^
```
ncompress:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/compression/ncompress/default.nix:14:3:
```
   |
14 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.binwalk-full:

Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python37Packages.binwalk:

Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python38Packages.binwalk-full:

Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python38Packages.binwalk:

Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python39Packages.binwalk-full:

Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python39Packages.binwalk:

Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
