From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] perlPackages: version bump IOCompress, CompressRawZlib, CompressRawBzip2
Date: Sun, 31 Oct 2021 20:08:25 +0000
Message-ID: <144035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144035
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Summary

Version bump (minor) of `perlPackages.{IOCompress,CompressRawZlib,CompressRawBzip2}`.

`perlPackages.IOCompress`: 2.096 -> 2.102
`perlPackages.CompressRawBzip2`: 2.096 -> 2.101
`perlPackages.CompressRawZlib`: 2.096 -> 2.101

Changelogs contain no notable changes.

###### Motivation for this change

Perl fails on a version check when `Compress::Raw::Zlib` is included by `Compress::Zlib` (part of perl?).
```
Compress::Raw::Zlib version 2.101 required--this is only version 2.096 at /nix/store/ypr273yvmr07n5n1w1gbcqnhpw7lbbvz-perl-5.34.0/lib/perl5/5.34.0/Compress/Zlib.pm line 11.
```
This PR updates `perlPackages.{IOCompress,CompressRawZlib,CompressRawBzip2}` all at once to keep inter-dependencies in check and avoid needlessly rebuilding `libreoffice`.

*Note:* causes rebuild of `libreoffice`, which I cannot build in reasonable time myself.

##### Reproduce
Somehow I can't reproduce this outside of a derivation being built (perl path issue?).
```
$ cat test.pl 
use Compress::Zlib ;
```
```
with import <nixpkgs> {};
stdenv.mkDerivation {
  pname = "test";
  version = "test";

  src = ./test.pl;

  unpackPhase = ''
    perl $src
  '';

  nativeBuildInputs = with pkgs.perlPackages; [
    perl
    CompressRawZlib
  ];
}
```
```shell
$ nix-build -I nixpkgs=$PWD test.nix 
these derivations will be built:
  /nix/store/c9mdanmivfndnrzkgjvj78s4nilx6sqh-test-test.drv
building '/nix/store/c9mdanmivfndnrzkgjvj78s4nilx6sqh-test-test.drv'...
unpacking sources
Compress::Raw::Zlib version 2.101 required--this is only version 2.096 at /nix/store/ypr273yvmr07n5n1w1gbcqnhpw7lbbvz-perl-5.34.0/lib/perl5/5.34.0/Compress/Zlib.pm line 11.
...
error: build of '/nix/store/c9mdanmivfndnrzkgjvj78s4nilx6sqh-test-test.drv' failed
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144035
base-commit: 919d1caf102db63e9636729b038353ba6c5c2654
