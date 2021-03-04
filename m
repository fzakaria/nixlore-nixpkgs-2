From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide (darwin): fix or enable darwin build for many packages (2)
Date: Thu, 04 Mar 2021 23:10:01 +0000
Message-ID: <115051.c791018963@nixpkgs.nixlore.dev>
In-Reply-To: <115051@nixpkgs.nixlore.dev>
References: <115051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115051#issuecomment-791018963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115051` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- hashdeep

18 packages built:

- aespipe
- agedu
- anthy
- boolstuff
- cconv
- clips
- cpptest
- cpputest
- dadadodo
- direvent
- dos2unix
- fanficfare
- libdsk
- loadwatch
- mednafen-server
- pcapfix
- podiff
- vimv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

aespipe:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/security/aespipe/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

cconv:

warning: EvalError
Cannot evaluate attribute ‘cconv’ in ‘/nix/store/l6cbj3mm18s3a8wbnvx2aafbaig3z854-nixpkgs’.

cpptest:

warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/cpptest/default.nix:15:5:
```
   |
15 |     license = lib.licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

dadadodo:

warning: license-missing
Package is missing a license

Near pkgs/tools/text/dadadodo/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

libdsk:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/emulators/libdsk/default.nix:16:5:
```
   |
16 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

loadwatch:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/loadwatch/default.nix:16:5:
```
   |
16 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

mednafen-server:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/mednafen/server.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

pcapfix:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/pcapfix/default.nix:16:5:
```
   |
16 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

podiff:

warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/text/podiff/default.nix:12:3:
```
   |
12 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
