From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: 2.1 -> 2.6
Date: Wed, 17 Feb 2021 10:45:46 +0000
Message-ID: <113175.c780469523@nixpkgs.nixlore.dev>
In-Reply-To: <113175@nixpkgs.nixlore.dev>
References: <113175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113175#issuecomment-780469523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113175` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- btrbk
- udiskie

9 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- ccache
- ccacheStdenv
- fop
- knightos-genkfs
- knightos-kimg
- knightos-mktiupgrade
- rep

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

asciidoc-full-with-plugins:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/typesetting/asciidoc/default.nix:160:3:
```
    |
160 |   patchPhase = with lib; ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

asciidoc-full:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/typesetting/asciidoc/default.nix:160:3:
```
    |
160 |   patchPhase = with lib; ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

ccache:

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/misc/ccache/default.nix:38:3:
```
   |
38 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

fop:

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/typesetting/fop/default.nix:15:3:
```
   |
15 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/typesetting/fop/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
