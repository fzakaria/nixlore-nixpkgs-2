From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Wed, 17 Feb 2021 19:32:10 +0000
Message-ID: <113405.c780798227@nixpkgs.nixlore.dev>
In-Reply-To: <113405@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#issuecomment-780798227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113405` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- gambit
- gambit-unstable
- gerbil
- gerbil-unstable

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gambit:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/local/opt/openssl@1.1/lib' doesn't match anything in file 'config.status'
```
Please check the offending substituteInPlace for typos or changes in source.

A likely typo in `git-version` argument was found, did you mean `version`?

Near pkgs/development/compilers/gambit/build.nix:25:10:
```
   |
25 |   inherit src version git-version;
   |          ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gambit/gambit-support.nix:33:5:
```
   |
33 |     license     = lib.licenses.lgpl21; # dual, also asl20
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/compilers/gambit/build.nix:65:3:
```
   |
65 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/gambit/build.nix:85:3:
```
   |
85 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

gambit-unstable:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/local/opt/openssl@1.1/lib' doesn't match anything in file 'config.status'
```
Please check the offending substituteInPlace for typos or changes in source.

A likely typo in `git-version` argument was found, did you mean `version`?

Near pkgs/development/compilers/gambit/build.nix:25:10:
```
   |
25 |   inherit src version git-version;
   |          ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gambit/gambit-support.nix:33:5:
```
   |
33 |     license     = lib.licenses.lgpl21; # dual, also asl20
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/compilers/gambit/build.nix:65:3:
```
   |
65 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/gambit/build.nix:85:3:
```
   |
85 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

gerbil:

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gerbil/build.nix:95:5:
```
   |
95 |     license     = lib.licenses.lgpl21; # also asl20, like Gambit
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/compilers/gerbil/build.nix:50:3:
```
   |
50 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `bash`.
Near pkgs/development/compilers/gerbil/build.nix:1:36:
```
  |
1 | { pkgs, gccStdenv, lib, coreutils, bash, # makeStaticLibraries,
  |                                    ^
```
gerbil-unstable:

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gerbil/build.nix:95:5:
```
   |
95 |     license     = lib.licenses.lgpl21; # also asl20, like Gambit
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/compilers/gerbil/build.nix:50:3:
```
   |
50 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `bash`.
Near pkgs/development/compilers/gerbil/build.nix:1:36:
```
  |
1 | { pkgs, gccStdenv, lib, coreutils, bash, # makeStaticLibraries,
  |                                    ^
```
