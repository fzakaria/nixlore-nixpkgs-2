From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 32 bit with address sanitizer missing libclang_rt.lsan-i386.a
Date: Wed, 23 Nov 2022 03:12:37 +0000
Message-ID: <201199.c1324495940@nixpkgs.nixlore.dev>
In-Reply-To: <201199@nixpkgs.nixlore.dev>
References: <201199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201199#issuecomment-1324495940
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case I can make it work with a recent enough clang (tried with 13 and 14… do you actually mean that it should work even with clang 10?), and for the 32 bits I just use `pkgs.pkgsi686Linux` instead of `pkgs`, without even using `-m32`. However, the leaks are not detected (nothing happens when I run a program with a leak):
`a.c`
```
#include <stdlib.h>
void *p;
int main() {
  p = malloc(7);
  p = 0; // The memory is leaked here.
  return 0;
}
```
`derivation.nix`
```
{ lib
, stdenv
, clang_14 # Fails with clang, you need a recent enough version
, ...
}:

stdenv.mkDerivation rec {
  pname = "";
  version = "";

  src = ./.;
  
  nativeBuildInputs = [ clang_14 ];
  # Same issue with -fsanitize=leak
  # just to make it look like https://clang.llvm.org/docs/LeakSanitizer.html
  buildPhase = ''
    clang -fsanitize=address -g a.c
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp a.out $out/bin/
  '';
}
```
`default.nix`
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.callPackage ./derivation.nix {}
# pkgs.pkgsi686Linux.callPackage ./derivation.nix {}
```
Commands:
```
$ nix-build
$ ASAN_OPTIONS=detect_leaks=1 ./result/bin/a.out
```
