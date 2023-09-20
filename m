From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Wed, 20 Sep 2023 07:53:45 +0000
Message-ID: <256270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `set-source-date-epoch-to-latest.sh` only correctly populates the `SOURCE_DATE_EPOCH` environment variable for archives that are unpacked during the derivation unpack phase. For fetchers that produce the source already-unpacked, such as `fetchFromGitea` and `fetchFromGitHub`, the timestamp is lost because the NAR format does not preserve file timestamps.

## Description of changes

This change introduces a `keepSourceDate` option to those fetchers which instructs them to retain the archive timestamp in `out/nix-support/SOURCE_DATE_EPOCH`, and updates `set-source-date-epoch-to-latest.sh` to pick it up.

TODO: more testing:
* [ ] does this work on darwin
* [ ] other filesystem types
* [ ] timezones
* [ ] different forges
* [x] FODs
* [ ] other fetchers
* [ ] derivations combining multiple sources

## Things done

You can test with:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  pname = "hello";
  version = "snapshot";

  src = pkgs.fetchFromGitea {
    domain = "codeberg.org";
    owner = "raboof";
    repo = "hello";
    rev = "81f51c650c8731a888b8418e86115269edf0c98d";
    hash = "sha256-3UcB/Fwmo+dIGzUImNOWwXHETXzYcWc/zjfx49I3Omo=";
    keepSourceDate = true;
  };

  installPhase = ''
    mkdir -p $out/bin
    cp hello $out/bin
  '';
}
```
```
$ $(nix-build hello.nix -I nixpkgs=/home/aengelen/nixpkgs-r13y)/bin/hello
Hello! 2023-09-19 19:02:06 called!
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256270
base-commit: e8f3fe8c6e51d782927787de195870fb50874877
