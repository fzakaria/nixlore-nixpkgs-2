From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libcdr: fix build
Date: Tue, 23 Feb 2021 15:52:02 +0000
Message-ID: <114084.c784301224@nixpkgs.nixlore.dev>
In-Reply-To: <114084@nixpkgs.nixlore.dev>
References: <114084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114084#issuecomment-784301224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114084` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- btrbk
- mate.mate-utils
- mojave-gtk-theme
- odpdown
- udiskie

  2 packages failed to build and are new build failures:

- ccache: log https://termbin.com/zunce <https://termbin.com/zunce>
- ccacheStdenv: log was empty

8 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- dblatexFull
- inkscape
- inkscape-with-extensions
- libcdr
- numix-cursor-theme
- rep

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

asciidoc-full-with-plugins:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/typesetting/asciidoc/default.nix:162:3:
```
    |
162 |   patchPhase = with lib; ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

asciidoc-full:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/typesetting/asciidoc/default.nix:162:3:
```
    |
162 |   patchPhase = with lib; ''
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

dblatexFull:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/typesetting/tex/dblatex/default.nix:60:3:
```
   |
60 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/typesetting/tex/dblatex/default.nix:66:3:
```
   |
66 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libcdr:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libcdr/default.nix:27:3:
```
   |
27 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

numix-cursor-theme:

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/icons/numix-cursor-theme/default.nix:26:3:
```
   |
26 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/numix-cursor-theme/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/numix-cursor-theme/default.nix:39:5:
```
   |
39 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
