From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] d2: fix version ldflag
Date: Tue, 01 Aug 2023 22:59:09 +0000
Message-ID: <246659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246659
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds the `v` prefix to version ldflag, otherwise it creates a diff with the pre-built binaries from upstream (which uses the full Git tag) in the SVG header:
```diff
@@ -1,4 +1,4 @@
-<?xml version="1.0" encoding="utf-8"?><svg xmlns=["http://www.w3.org/2000/svg"](http://www.w3.org/2000/svg) xmlns:xlink=["http://www.w3.org/1999/xlink"](http://www.w3.org/1999/xlink) d2Version="0.5.1" preserveAspectRatio="xMinYMin meet" viewBox="0 0 1147 1671"><svg id="d2-svg" class="d2-1395872583" width="1147" height="1671" viewBox="-68 -89 1147 1671"><rect x="-68.000000" y="-89.000000" width="1147.000000" height="1671.000000" rx="0.000000" class=" fill-N7" stroke-width="0" /><style type="text/css"><![CDATA[
+<?xml version="1.0" encoding="utf-8"?><svg xmlns=["http://www.w3.org/2000/svg"](http://www.w3.org/2000/svg) xmlns:xlink=["http://www.w3.org/1999/xlink"](http://www.w3.org/1999/xlink) d2Version="v0.5.1" preserveAspectRatio="xMinYMin meet" viewBox="0 0 1147 1671"><svg id="d2-svg" class="d2-1395872583" width="1147" height="1671" viewBox="-68 -89 1147 1671"><rect x="-68.000000" y="-89.000000" width="1147.000000" height="1671.000000" rx="0.000000" class=" fill-N7" stroke-width="0" /><style type="text/css"><![CDATA[
 .d2-1395872583 .text {
     font-family: "d2-1395872583-font-regular";
 }
```
```diff
-d2Version="0.5.1"
+d2Version="v0.5.1"
```
It is especially a problem when collaborating with others in Git.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246659
base-commit: c8565c74bc3066efc3319e83ab63f85b9cab1a4d
