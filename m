From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/development: switch to fetchFromGitHub part 3
Date: Wed, 24 Nov 2021 23:38:50 +0000
Message-ID: <143870.c978468128@nixpkgs.nixlore.dev>
In-Reply-To: <143870@nixpkgs.nixlore.dev>
References: <143870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143870#issuecomment-978468128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 143870` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and are new build failures:

- ocamlPackages.eliom: log was empty
- ocamlPackages.js_of_ocaml-tyxml: log was empty
- ocamlPackages.ocsigen-start: log was empty
- ocamlPackages.ocsigen-toolkit: log was empty
- ocamlPackages.reactivedata: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ocamlPackages.eliom:

warning: unclear-gpl
`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/ocaml-modules/eliom/default.nix:54:5:
```
   |
54 |     license = lib.licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/ocaml-modules/eliom/default.nix:21:3:
```
   |
21 |   buildInputs = [ ocaml which findlib js_of_ocaml-ocamlbuild
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

ocamlPackages.js_of_ocaml-tyxml:

warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix:24:5:
```
   |
24 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `ocaml`.
Near pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix:2:3:
```
  |
2 | , ocaml, cmdliner, cppo, yojson, ppxlib
  |   ^
```
ocamlPackages.ocsigen-start:

warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/ocaml-modules/ocsigen-start/default.nix:8:3:
```
  |
8 |   name = "ocaml${ocaml.version}-ocsigen-start-${version}";
  |   ^
```
Near pkgs/development/ocaml-modules/ocsigen-start/default.nix:9:3:
```
  |
9 |   version = "4.3.0";
  |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md

ocamlPackages.ocsigen-toolkit:

warning: unclear-gpl
`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix:32:5:
```
   |
32 |     license = lib.licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

ocamlPackages.reactivedata:

warning: unclear-gpl
`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/ocaml-modules/reactivedata/default.nix:28:5:
```
   |
28 |     license = licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
