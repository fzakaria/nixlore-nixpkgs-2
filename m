From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osu-lazer: 2022.1101.0 -> 2022.1228.0
Date: Tue, 27 Dec 2022 20:58:23 +0000
Message-ID: <208019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208019
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updated with `update.sh` in the package directory, but only tested on NixOS 22.05 because I haven’t upgraded yet. Release notes here but not exhaustive: [2022.1227.0](https://github.com/ppy/osu/releases/tag/2022.1227.0), [2022.1228.0](https://github.com/ppy/osu/releases/tag/2022.1228.0).

@oxalica @thiagokokada:

1. Could you please check if this works on 22.11 or 23.05, optionally removing the dotnet-sdk and dotnet-runtime lines that are no longer needed?
2. What do you think about switching to or providing a version that wraps the official AppImage (see below)? osu! lazer can now submit scores, but only if we use the AppImage, otherwise we get “invalid client hash” errors in network.log (ppy/osu#12491).
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.appimageTools.wrapType2 {
  name = "osu";
  src = pkgs.fetchurl {
    url = "https://github.com/ppy/osu/releases/download/2022.1227.0/osu.AppImage";
    sha256 = "qawPm52P7dLFJlV3mNKuoEZTHjSdbkvGTg5I3kLumic=";
  };
  extraPkgs = pkgs: with pkgs; [ icu ];
}
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux (**22.05 only**)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] ~~For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))~~
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208019
base-commit: 2c61f5d668a09d00c5d187966529b6eeb9f9f667
