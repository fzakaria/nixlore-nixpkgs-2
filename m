From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-fonts: split into 1618 packages
Date: Wed, 08 Feb 2023 16:30:35 +0000
Message-ID: <215335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215335
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

google-fonts is a huge package (1.5 GB uncompressed)
and i would prefer one package per font family

## alternatives

override + [sparse checkout](https://github.com/NixOS/nixpkgs/pull/135881)

when a package needs some font it can do
```nix
{ google-fonts }:
let
  roboto = google-fonts.override {
    path = "apache/roboto";
    rev = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx";
    sha256 = "";
  };
in
...
```
## eval cost

with `recurseIntoAttrs`. without recurseIntoAttrs there is no difference
```nix
{
  #google-fonts = callPackage ../data/fonts/google-fonts { };
  google-fonts = recurseIntoAttrs (callPackage ../data/fonts/google-fonts { });
```
```
/run/current-system/sw/bin/time -v \
nix-env --extra-experimental-features no-url-literals --option system x86_64-linux --file . -qaP --json --out-path --show-trace --no-allow-import-from-derivation >all.json
Maximum resident set size (kbytes): 9504960
Maximum resident set size (kbytes): 9634772 = +130 MB = +1.37 % (recurseIntoAttrs)

du -b all.json
17957019        all.json
18436961        all.json = +480 KB = +2.67 %
```
## test
```
nix-build . -A google-fonts.roboto
```
`( cd result && find * -type f )`
```
share/fonts/truetype/Roboto-ThinItalic.ttf
share/fonts/truetype/RobotoCondensed-BoldItalic.ttf
share/fonts/truetype/Roboto-Thin.ttf
share/fonts/truetype/Roboto-Regular.ttf
share/fonts/truetype/RobotoCondensed-Bold.ttf
share/fonts/truetype/Roboto-Black.ttf
share/fonts/truetype/Roboto-Medium.ttf
share/fonts/truetype/RobotoCondensed-LightItalic.ttf
share/fonts/truetype/Roboto-Italic.ttf
share/fonts/truetype/Roboto-MediumItalic.ttf
share/fonts/truetype/Robotox5Bwdth,wghtx5D.ttf
share/fonts/truetype/Roboto-Bold.ttf
share/fonts/truetype/RobotoCondensed-MediumItalic.ttf
share/fonts/truetype/RobotoCondensed-Regular.ttf
share/fonts/truetype/RobotoCondensed-Medium.ttf
share/fonts/truetype/Roboto-BlackItalic.ttf
share/fonts/truetype/Roboto-Light.ttf
share/fonts/truetype/Roboto-LightItalic.ttf
share/fonts/truetype/Roboto-BoldItalic.ttf
share/fonts/truetype/Roboto-Italicx5Bwdth,wghtx5D.ttf
share/fonts/truetype/RobotoCondensed-Italic.ttf
share/fonts/truetype/RobotoCondensed-Light.ttf
```
## todo

- use [runCommandLocal](https://ryantm.github.io/nixpkgs/builders/trivial-builders/#trivial-builder-runCommandLocal) instead of `stdenvNoCC.mkDerivation`
- use recurseIntoAttrs? (note: im not using mkScope because i dont need recursion)
- fix filenames
  - `share/fonts/truetype/Roboto-Italicx5Bwdth,wghtx5D.ttf` actual
  - `share/fonts/truetype/Roboto-Italic[wdth,wght].ttf` expected
- update.sh: use only git fetch
- add version to every font-family? (non-trivial to implement + i dont see much value in this, as the fonts are "versioned" by the file checksums)
- ignore [cc-by-sa/knowledge](https://github.com/google/fonts/tree/main/cc-by-sa/knowledge) = docs

## done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## ping

@manveru

## related

https://github.com/NixOS/rfcs/pull/109

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215335
base-commit: 94a6a5c81a232a98c6df0977ab16019d759135e5
