From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] blas/lapack: increase flexibility of wrappers
Date: Fri, 11 Feb 2022 14:25:56 +0000
Message-ID: <158484.c1036265744@nixpkgs.nixlore.dev>
In-Reply-To: <158484@nixpkgs.nixlore.dev>
References: <158484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158484#issuecomment-1036265744
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried a few packages locally with these changes, and observed some failures, that probably should not be there?

Building some test packages with amd-blis and amd-libflame
```
nix-build -E "
let
  blasOvl = self: super: {
    blas = super.blas.override { blasProvider = super.amd-blis; };
    lapack = super.lapack.override { lapackProvider = super.amd-libflame; };
  };
  pkgs = import ./default.nix {
    overlays = [ blasOvl ];
  };

in { inherit (pkgs) scalapack cp2k;
      numpy = pkgs.python3.pkgs.numpy;
   }
"
```
  * `scalapack` fails multiple tests (5, 6, 8, 12, 14, 15, 26, 27, and possibly more. Didn't wait for it to finish)

------------
Building test packages with blas-reference and lapack-reference
```
nix-build -E "
let
  blasOvl = self: super: {
    blas = super.blas.override { blasProvider = super.blas-reference; };
    lapack = super.lapack.override { lapackProvider = super.lapack-reference; };
  };
  pkgs = import ./default.nix {
    overlays = [ blasOvl ];
  };

in { inherit (pkgs) scalapack cp2k;
      numpy = pkgs.python3.pkgs.numpy;
   }
"
```
  * `blas` does not evaluate as libcblas is missing:
    ```
     these 2 derivations will be built:
       /nix/store/7pfc2fxmhwfm10lc2ybd01hdm0cmyg2h-blas-3.drv
       /nix/store/hjqi815iw0xq08awxlls5bvif3nv726s-scalapack-2.1.0.drv
     building '/nix/store/7pfc2fxmhwfm10lc2ybd01hdm0cmyg2h-blas-3.drv'...
     unpacking sources
     patching sources
     installing
     /nix/store/g16y5z4kj2cyc0nm0ss8sywy75p4fc3f-blas-3.10.0/lib/libcblas.so.3 does not exist, blas-3.10.0 does not provide libcblas.
     error: builder for '/nix/store/7pfc2fxmhwfm10lc2ybd01hdm0cmyg2h-blas-3.drv' failed with exit code 1;
            last 4 log lines:
            > unpacking sources
            > patching sources
            > installing
            > /nix/store/g16y5z4kj2cyc0nm0ss8sywy75p4fc3f-blas-3.10.0/lib/libcblas.so.3 does not exist, blas-3.10.0 does not provide libcblas.
            For full logs, run 'nix log /nix/store/7pfc2fxmhwfm10lc2ybd01hdm0cmyg2h-blas-3.drv'.
     error: 1 dependencies of derivation '/nix/store/hjqi815iw0xq08awxlls5bvif3nv726s-scalapack-2.1.0.drv' failed to build

    ```
  * `numpy`: fails with an attribute error due to name conflicts: 
    ```
        error: dynamic attribute 'blas' already defined at /home/phillip/Dokumente/Git/nixpkgs/pkgs/development/python-modules/numpy/default.nix:34:7

       at /home/phillip/Dokumente/Git/nixpkgs/pkgs/development/python-modules/numpy/default.nix:23:7:

           22|     text = (lib.generators.toINI {} {
           23|       ${blas.implementation} = {
             |       ^
           24|         include_dirs = "${lib.getDev blas}/include:${lib.getDev lapack}/include";
    ```
