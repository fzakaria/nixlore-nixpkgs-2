From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 09 Apr 2023 21:25:13 +0000
Message-ID: <225503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Generate `tlType == "bin"` containers based on the lists of binary files in texlive.tlpdb.xz, and include all `doc` packages with man pages by default (since we were losing the `bin.core` man pages in the process).

Fixes #118745, fixes #171230, fixes #180475, fixes #223923, fixes #125068 (possibly fixes #107721?) and a variety of issues nobody ever reported about scripts. E.g. plenty of missing aliases (`cllualatex`, `latexdef`, `rpdfcrop`, ...).

Other benefits:
- `bin.core` is not included anymore: we are now free to split the outputs of `bin.core` even further, for instance separate `bin.kpathsea` – `mkPkgBin` will fail anytime we get the splitting wrong
- prevent divergence from TeX Live by minimising hard-coded  paths (looking at you `scripts.lst`!)
- ensure shebangs are in Nix (with `tests.texlive.shebangs`)
- a generic mechanism for ad-hoc script patching
- shorter and measurably faster `texlive.combine` (most of the time is still about the formats, of course)
- discover missing binaries, right now `biber-ms` and `xpdfopen`
- man pages for scripts!

Downsides:
- some binaries change name, or more precisely gain an extension, depending on how they are packaged on TeX Live (as opposed to stripping all extension, as it was done in `texlive.combine`)
- I had to link `asymptote`, which may be on a slightly different version than TeX Live, and also becomes a ~cyclic build dependency which is very annoying

###### OUTSTANDING ISSUES
- [ ] evaluation of Nixpkgs is measurably slower
- [X] unclear if tcl scripts should depend on `tcl` or on `tk` by default
- [x] enable overriding interpreter versions using `extraBuildInputs` (e.g. to include packages) – requires using `$(command -v perl)` instead of `${perl}/bin/perl`
- [X] `asymptote` is a major pain, I suggest we omit its binaries for now
- [X] testing? (e.g. run `$script --help` for every binary?)
- [x] ...I am forgetting something right now, will add later...

###### Notes for future tweaks
- scripts should be patched directly in `bin.nix` where possible (e.g. `mkocp`, `xdvi`)
- switch to the true `mktexlsr`
- `tlmgr` and `tlshell` are not quite working due to a few files missing (config.guess, texlive.tlpdb)
- improve the code for runtime dependencies (including: does `lib.makeBinPath` cross compile correctly?)

###### Things done
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225503
base-commit: 8da2ab6551f8e7fd5008948ec8c211f606da7e2c
