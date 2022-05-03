From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Tue, 03 May 2022 05:08:30 +0000
Message-ID: <148539.c1115744183@nixpkgs.nixlore.dev>
In-Reply-To: <148539@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#issuecomment-1115744183
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Will check that, let me rebuild gfortran and check if fftw now cross-compiles again.</s>

Causes an eval error:
```
rick@nixos-asus:~/hobby/nixos-mobile-nixpkgs$ nix build .#pkgsCross.aarch64-multiplatform.fftw
error: attribute 'gccStdenv' missing

       at /nix/store/ajb3irf7jmjl282mx3w06sq34d3swpav-source/pkgs/top-level/all-packages.nix:12683:22:

        12682|   # Use the same GCC version as the one from stdenv by default
        12683|   gfortran = wrapCC (targetPackages.gccStdenv.cc.cc.override {
             |                      ^
        12684|     name = "gfortran";
(use '--show-trace' to show detailed location information)
```
The gfortran I just built with `nix build .#pkgsCross.aarch64-multiplatform.buildPackages.gfortran` seems to be referencing the right compiler now though:
```
rick@nixos-asus:~/hobby/nixos-mobile-nixpkgs$ ./result/bin/aarch64-unknown-linux-gnu-gcc 
aarch64-unknown-linux-gnu-gcc: fatal error: no input files
compilation terminated.
```
