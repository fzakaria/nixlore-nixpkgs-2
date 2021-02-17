From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdfview: 2.14 -> 3.1.2
Date: Wed, 17 Feb 2021 22:25:35 +0000
Message-ID: <113349.c780895243@nixpkgs.nixlore.dev>
In-Reply-To: <113349@nixpkgs.nixlore.dev>
References: <113349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113349#issuecomment-780895243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113349` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- hdf5
- hdfview

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

hdf5:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/hdf5/default.nix:67:3:
```
   |
67 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/hdf5/default.nix:56:5:
```
   |
56 |     ./bin-mv.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

hdfview:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/hdfview/default.nix:44:3:
```
   |
44 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/misc/hdfview/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/hdfview/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
