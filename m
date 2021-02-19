From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Fri, 19 Feb 2021 18:24:17 +0000
Message-ID: <113295.c782253948@nixpkgs.nixlore.dev>
In-Reply-To: <113295@nixpkgs.nixlore.dev>
References: <113295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295#issuecomment-782253948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113295` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- apg
- boxes
- hactool
- haproxy
- micronucleus
- mosml

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

apg:

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/security/apg/default.nix:8:3:
```
  |
8 |   configurePhase = ''
  |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/apg/default.nix:14:5:
```
   |
14 |     ./apg.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/apg/default.nix:15:5:
```
   |
15 |     ./phony-install-target.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

boxes:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/text/boxes/default.nix:43:5:
```
   |
43 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/boxes/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

hactool:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/compression/hactool/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

haproxy:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/haproxy/default.nix:67:5:
```
   |
67 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

micronucleus:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/micronucleus/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/micronucleus/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

mosml:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/mosml/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/mosml/default.nix:7:3:
```
  |
7 |   buildInputs = [ gmp perl ];
  |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
