From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: fix or enable darwin build for many packages
Date: Wed, 03 Mar 2021 15:32:53 +0000
Message-ID: <114976.c789801500@nixpkgs.nixlore.dev>
In-Reply-To: <114976@nixpkgs.nixlore.dev>
References: <114976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114976#issuecomment-789801500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114976` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

14 packages built:

- QuadProgpp
- _0x0
- _4th
- arachne-pnr
- gprolog
- miranda
- mpage
- muon
- numdiff
- rasm
- serpent
- snooze
- uni2ascii
- yaml-merge

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

QuadProgpp:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/science/math/QuadProgpp/default.nix:23:5:
```
   |
23 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

_4th:

error: no-flags-spaces
`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/development/compilers/4th/default.nix:14:3:
```
   |
14 |   makeFlags = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/4th/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/4th/default.nix:36:5:
```
   |
36 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

arachne-pnr:

warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/arachne-pnr/default.nix:22:3:
```
   |
22 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

gprolog:

warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/gprolog/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

mpage:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/text/mpage/default.nix:15:3:
```
   |
15 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

numdiff:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/text/numdiff/default.nix:23:5:
```
   |
23 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

rasm:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/rasm/default.nix:30:5:
```
   |
30 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

uni2ascii:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/text/uni2ascii/default.nix:11:5:
```
   |
11 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
