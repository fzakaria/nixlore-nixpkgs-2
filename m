From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/development: switch to fetchFromGitHub part 4
Date: Sat, 20 Nov 2021 20:29:04 +0000
Message-ID: <143900.c974707277@nixpkgs.nixlore.dev>
In-Reply-To: <143900@nixpkgs.nixlore.dev>
References: <143900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143900#issuecomment-974707277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 143900` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build and are new build failures:

- comby: log was empty
- coqPackages.serapi: log was empty
- dot-merlin-reader: log was empty
- dune-release: log was empty
- eff: log was empty
- fstar: log was empty
- haxe_4_0: log was empty
- sks: log was empty
- stog: log was empty

34 packages built:

- acgtk
- framac
- google-drive-ocamlfuse
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_1
- jackline
- libbap
- ligo
- liquidsoap
- ocaml-crunch
- ocamlformat_0_11_0
- ocamlformat_0_12
- ocamlformat_0_13_0
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocamlformat_0_17_0
- ocamlformat_0_18_0
- opa
- python38Packages.bap
- python39Packages.bap
- satysfi
- sawjap
- soupault
- wayland-proxy-virtwl
- why3

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

comby:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/build-support/ocaml/dune.nix:40:3:
```
   |
40 |   meta = (args.meta or {}) // { platforms = args.meta.platforms or ocaml.meta.platforms; };
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

eff:

warning: build-tools-in-build-inputs
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/eff/default.nix:18:3:
```
   |
18 |   buildInputs = [ which ] ++ (with ocamlPackages; [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

framac:

error: build log of '/nix/store/bai3j3ss1jzpybv5k0fv79ldz68nchk4-frama-c-23.1' is not available
When evaluating attribute ‘framac’:
warning: unclear-gpl
`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/frama-c/default.nix:83:5:
```
   |
83 |     license     = lib.licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
doxygen is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/analysis/frama-c/default.nix:46:3:
```
   |
46 |   buildInputs = with ocamlPackages; [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/development/tools/analysis/frama-c/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, makeWrapper, writeText
  |                          ^
```
haxePackages.hxcs:

error: build log of '/nix/store/wan16r57i0x1zj6whbd108xq79nhvswd-hxcs-3.4.0' is not available
When evaluating attribute ‘haxePackages.hxcs’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:31:9:
```
   |
31 |         name = "${libname}-${version}";
   |         ^
```
Near pkgs/top-level/haxe-packages.nix:86:7:
```
   |
86 |       version = "3.4.0";
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:54:9:
```
   |
54 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haxePackages.hxjava:

error: build log of '/nix/store/rippp9pbik4kbpswhj85cjw48srk2wdd-hxjava-3.2.0' is not available
When evaluating attribute ‘haxePackages.hxjava’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:31:9:
```
   |
31 |         name = "${libname}-${version}";
   |         ^
```
Near pkgs/top-level/haxe-packages.nix:78:7:
```
   |
78 |       version = "3.2.0";
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:54:9:
```
   |
54 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haxePackages.hxnodejs_4:

error: build log of '/nix/store/05i7q5zmimiknaqgcpp8mllxkkcj1z5k-hxnodejs-4.0.9' is not available
When evaluating attribute ‘haxePackages.hxnodejs_4’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:31:9:
```
   |
31 |         name = "${libname}-${version}";
   |         ^
```
Near pkgs/top-level/haxe-packages.nix:94:7:
```
   |
94 |       version = "4.0.9";
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:54:9:
```
   |
54 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

hxcpp:

error: build log of '/nix/store/ff8h5469yrpby0sgyiv8lvbksyklbs73-hxcpp-4.1.15' is not available
When evaluating attribute ‘hxcpp’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:31:9:
```
   |
31 |         name = "${libname}-${version}";
   |         ^
```
Near pkgs/top-level/haxe-packages.nix:64:7:
```
   |
64 |       version = "4.1.15";
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:54:9:
```
   |
54 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

jackline:

error: build log of '/nix/store/yr6zv6mcdjz0rwhhrqanllc167fjg5fm-ocaml4.08.1-jackline-unstable-2021-08-10' is not available
When evaluating attribute ‘jackline’:
warning: attribute-typo
A likely typo in the `nativeBuildInpts` argument was found, did you mean `nativeBuildInputs`?

Near pkgs/applications/networking/instant-messengers/jackline/default.nix:20:3:
```
   |
20 |   nativeBuildInpts = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md

liquidsoap:

error: build log of '/nix/store/5dpyi74q4nzg3qg7wrkmvqrf8lyjzwxz-liquidsoap-full-1.4.2' is not available
When evaluating attribute ‘liquidsoap’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/audio/liquidsoap/full.nix:71:5:
```
   |
71 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/audio/liquidsoap/full.nix:53:3:
```
   |
53 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

opa:

error: build log of '/nix/store/695x5ba84z261vck0pxxpds020wmlqgg-opa-4310' is not available
When evaluating attribute ‘opa’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/opa/default.nix:74:5:
```
   |
74 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/opa/default.nix:47:3:
```
   |
47 |   buildInputs = [ which perl jdk openssl coreutils zlib ncurses
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/opa/default.nix:47:3:
```
   |
47 |   buildInputs = [ which perl jdk openssl coreutils zlib ncurses
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
error: no-flags-spaces
`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/development/compilers/opa/default.nix:45:3:
```
   |
45 |   configureFlags = [ "-ocamlfind ${ocamlPackages.findlib}/bin/ocamlfind" ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md

python38Packages.bap:

error: build log of '/nix/store/ik0sz1kbsksn9rmfsysrwvgmz3h53xfz-python3.8-bap-1.3.1' is not available
When evaluating attribute ‘python38Packages.bap’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/bap/default.nix:18:
```
   |
18 |     description = "Platform for binary analysis. It is written in OCaml, but can be used from other languages.";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.bap:

error: build log of '/nix/store/q31f9qx6xyxndjam86q0av086yk23i6n-python3.9-bap-1.3.1' is not available
When evaluating attribute ‘python39Packages.bap’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/bap/default.nix:18:
```
   |
18 |     description = "Platform for binary analysis. It is written in OCaml, but can be used from other languages.";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

stog:

warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/stog/default.nix:26:5:
```
   |
26 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

why3:

error: build log of '/nix/store/3r9vysx55k8svw6ashwz60kn6dm52sxp-why3-1.4.0' is not available
When evaluating attribute ‘why3’:
warning: unclear-gpl
`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/science/logic/why3/default.nix:42:5:
```
   |
42 |     license     = licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/science/logic/why3/default.nix:1:26:
```
  |
1 | { callPackage, fetchurl, fetchpatch, lib, stdenv
  |                          ^
```
