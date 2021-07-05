From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 02:41:09 +0000
Message-ID: <129289.c873740766@nixpkgs.nixlore.dev>
In-Reply-To: <129289@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#issuecomment-873740766
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129289` at a84215ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages marked as broken and skipped:

- grass
- libvmi
- mvapich
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.pygmt
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.pygmt
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- yosys-bluespec

  6987 packages skipped due to time constraints:

- EBTKS
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.functional-linear-algebra
- agdaPackages.generic
- agdaPackages.iowa-stdlib
- agdaPackages.standard-library
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apostrophe
- ...

  2 packages built successfully:

- argp-standalone
- haskell.compiler.ghc8102BinaryMinimal

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/argp-standalone/default.nix:31:53:
```
   |
31 |        lib.optionals stdenv.hostPlatform.isDarwin [ patch-argp-fmtstream ]
   |                                                     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/argp-standalone/default.nix:32:52:
```
   |
32 |     ++ lib.optionals stdenv.hostPlatform.isLinux [ patch-throw-in-funcdef patch-shared ];
   |                                                    ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ghc/8.10.2-binary.nix:135:3:
```
    |
135 |   name = "ghc-${version}-binary";
    |   ^
```
Near pkgs/development/compilers/ghc/8.10.2-binary.nix:133:10:
```
    |
133 |   inherit version;
    |          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/argp-standalone/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/argp-standalone/default.nix:32:75:
```
   |
32 |     ++ lib.optionals stdenv.hostPlatform.isLinux [ patch-throw-in-funcdef patch-shared ];
   |                                                                           ^
```
--------

Result of `nixpkgs-review pr 129289` at a84215ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- googleearth-pro
- grass

  7117 packages skipped due to time constraints:

- EBTKS
- agda (agdaPackages.agda)
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.functional-linear-algebra
- agdaPackages.generic
- agdaPackages.iowa-stdlib
- agdaPackages.standard-library
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- ...

  2 packages built successfully:

- argp-standalone
- haskell.compiler.ghc865Binary

  7 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/argp-standalone/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/ghc/8.6.5-binary.nix:188:3:
```
    |
188 |   meta = rec {
    |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ghc/8.10.2-binary.nix:135:3:
```
    |
135 |   name = "ghc-${version}-binary";
    |   ^
```
Near pkgs/development/compilers/ghc/8.10.2-binary.nix:133:10:
```
    |
133 |   inherit version;
    |          ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/argp-standalone/default.nix:32:75:
```
   |
32 |     ++ lib.optionals stdenv.hostPlatform.isLinux [ patch-throw-in-funcdef patch-shared ];
   |                                                                           ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ghc/8.6.5-binary.nix:38:3:
```
   |
38 |   name = "ghc-${version}-binary";
   |   ^
```
Near pkgs/development/compilers/ghc/8.6.5-binary.nix:36:3:
```
   |
36 |   version = "8.6.5";
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/argp-standalone/default.nix:31:53:
```
   |
31 |        lib.optionals stdenv.hostPlatform.isDarwin [ patch-argp-fmtstream ]
   |                                                     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/argp-standalone/default.nix:32:52:
```
   |
32 |     ++ lib.optionals stdenv.hostPlatform.isLinux [ patch-throw-in-funcdef patch-shared ];
   |                                                    ^
```
