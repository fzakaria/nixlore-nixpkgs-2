From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to craft an environment with overridden glibc
Date: Fri, 09 Jul 2021 01:42:00 +0000
Message-ID: <129595.c876850551@nixpkgs.nixlore.dev>
In-Reply-To: <129595@nixpkgs.nixlore.dev>
References: <129595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129595#issuecomment-876850551
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zhaofengli Thanks, that seems to _almost_ work (details further down which part doesn't).

It's a bit long, but not very complicated.

First, based on your suggestion, I found this similar override to provide no libc in the environment:

https://nixos.wiki/wiki/C#Get_a_compiler_without_default_libc

It suggests
```
    bintools = wrapBintoolsWith {
      bintools = binutils-unwrapped;
      libc = null;
    };
```
Do you happen to know how `wrapBintoolsWith` compares with your direct `binutils.override` / should one of them be preferred?

---

What doesn't work yet:

Compiled binaries don't seem to be very sure which version of glibc they are running with:
```nix
# How to overried libc.
# Doesn't quite work as expected yet.
# From: https://github.com/NixOS/nixpkgs/issues/129595#issuecomment-876087007

# Usage:
#
#     $ cat glibc-version.c
#     // From https://dev.to/0xbf/how-to-get-glibc-version-c-lang-26he
#     #include <gnu/libc-version.h>
#     #include <stdio.h>
#     #include <unistd.h>
#
#     int main() {
#         // method 1, use macro
#         printf("%d.%d\n", __GLIBC__, __GLIBC_MINOR__);
#
#         // method 2, use gnu_get_libc_version
#         puts(gnu_get_libc_version());
#
#         // method 3, use confstr function
#         char version[30] = {0};
#         confstr(_CS_GNU_LIBC_VERSION, version, 30);
#         puts(version);
#
#         return 0;
#     }
#
#     # Set general nixpkgs to nixos-21.05 which has glibc 2.32.
#     # Further down below, we'll try to override the glibc to 2.31 from nixos-20.09.
#     $ NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/c06613c25df3fe1dd26243847a3c105cf6770627.tar.gz nix-shell shell-override-glibc-version.nix --run 'gcc glibc-version.c -o glibc-version && ./glibc-version'

with import <nixpkgs> {};
let
  patchedLibc = (import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/359e6542e1d41eb18df55c82bdb08bf738fae2cf.tar.gz"; # commit nixos-20.09
    sha256 = "05v28njaas9l26ibc6vy6imvy7grbkli32bmv0n32x6x9cf68gf9";
  }) {}).glibc;

  # By default the cc-wrapper includes libc headers (see
  # https://nixos.wiki/wiki/C#Get_a_compiler_without_default_libc).
  # We must override it to ensure it uses our patched libc.
  gccWithPatchedLibc =
    wrapCCWith {
      cc = gcc-unwrapped;
      libc = patchedLibc;
      bintools = binutils.override {
        libc = patchedLibc;
      };

      # Potential alternative:

      # cc = gcc.cc;
      # bintools = wrapBintoolsWith {
      #   bintools = binutils-unwrapped;
      #   libc = patchedLibc;
      # };
    };


  stdenvWithPatchedLib =
    # stdenv also by default brings in the normal gcc with the normal libc;
    # we need to override the CC inside the stdenv to use ours.
    (overrideCC stdenv gccWithPatchedLibc)
      # TODO: Would this be the right place to add `-static` support?
      # We also need to add `glibc.static` to the stdenv's environment.
      .override (prev: {
        extraBuildInputs = (prev.extraBuildInputs or []) ++ [
          # patchedLibc.static # so that we can compile with `-static` or `-static-pie`
        ];
      })
    ;
in
  stdenvWithPatchedLib.mkDerivation {
    name = "env";
    nativeBuildInputs = [
      bashInteractive
    ];
    buildInputs = [
      # TODO: Or would this be the right place to add `-static` support?
      # patchedLibc.static
    ];
    hardeningDisable = [ "all" ]; # just for testing
  }
```
`glibc-version.c`:
```c
#include <gnu/libc-version.h>
#include <stdio.h>
#include <unistd.h>

int main() {
    // method 1, use macro
    printf("%d.%d\n", __GLIBC__, __GLIBC_MINOR__);

    // method 2, use gnu_get_libc_version 
    puts(gnu_get_libc_version());

    // method 3, use confstr function
    char version[30] = {0};
    confstr(_CS_GNU_LIBC_VERSION, version, 30);
    puts(version);

    return 0;
}
```
Running `NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/c06613c25df3fe1dd26243847a3c105cf6770627.tar.gz nix-shell shell-override-glibc-version.nix --run 'gcc glibc-version.c -o glibc-version && ./glibc-version'` gives output:
```
2.32
2.31
glibc 2.31
```
As shown, the compile-time macro `__GLIBC_MINOR__`  does not expand to the version we've overridden glibc to.
