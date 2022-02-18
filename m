From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Fix android prebuilt toolchains
Date: Fri, 18 Feb 2022 04:23:28 +0000
Message-ID: <160554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current android toolchains are horribly broken. They either don't build code at all or produce broken executables.
I picked up https://github.com/NixOS/nixpkgs/pull/113122 work and fixed things up more. Also updated the ndk / android package lists.

You can test basic operation with the following nix file:
```nix
{ pkgs ? import (fetchTarball "https://github.com/Cloudef/nixpkgs/archive/android-prebuilt.tar.gz") {} }:

# hello.c
# #include <stdio.h>
# int main() {
#    printf("hello world\n");
#    return 0;
# }

pkgs.pkgsCross.armv7a-android-prebuilt.stdenv.mkDerivation {
   name = "hello";
   src = ./.;
   nativeBuildInputs = [ pkgs.which ];
   buildPhase = "echo $CC; which $CC; $CC --version; $CC hello.c -o hello";
   installPhase = "install -Dm755 hello -t $out";
}
```
It should give you a dynamically linked binary:
```
result/hello: ELF 32-bit LSB pie executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /system/bin/linker, not stripped
```
Which will run on real device:
```
:/data/data/org.galexander.sshd/files $ ./hello
hello world
```
Also tested on another project:
```
:/data/data/org.galexander.sshd/files $ ./box86
Box86 with Dynarec v0.2.5 da6b6bb built on Feb 18 2022 04:10:17


This is Box86, the Linux x86 emulator with a twist

Usage is box86 [options] path/to/software [args]
to launch x86 software
```
Also wine compiled for i686-android running through the above emulator inside phone:
```
data/user/0/org.galexander.sshd/files/box86 wine                                                                                              <
Box86 with Dynarec v0.2.5 da6b6bb built on Feb 18 2022 04:10:17
Warning, PreInit Array (size=8) present and ignored!
Usage: wine PROGRAM [ARGUMENTS...]   Run the specified program
       wine --help                   Display this help and exit
       wine --version                Output version information and exit
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160554
base-commit: 72f17cca89ec773e5845f5fa1bffcf0b7a4e2094
