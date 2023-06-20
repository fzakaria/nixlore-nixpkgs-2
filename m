From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Tue, 20 Jun 2023 10:11:41 +0000
Message-ID: <238739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This is a slight modification of fa7428470abdfea7a4e1e1ac5d3e9ebac452f2a2, which has been reverted in 205ee073b053fc4d87d5adf2ebd44ebbef7bca4d due to it breaking the evaluation on Hydra (probably because of excessive stack usage). Sorry about that.~~

~~In this version, `lib.foldl` has been replaced by `builtins.foldl'` in both folds, which does indeed cut down the neccessary stack size significantly: `nix-instantiate -A texlive.combined.scheme-full` runs successfully with the stack limited to 300kB (`ulimit -s 300`), whereas the version with `lib.foldl` required more than 20MB.~~

~~I could not measure a significant difference in runtime between the versions without licensing metadata, `lib.foldl` and `builtins.foldl'`. All three versions need around 2.4s to instantiate `texlive.combined.scheme-full` on my machine with run-to-run deviations being larger than the differences between the versions.~~

~~Not sure how to correctly test this, as `nixpkgs-review` as well as @ofborg also evaluated nixpkgs in the previous version without problems.~~

This now uses hardcoded version information to reduce the evaluation hit further. A tests ensures that the hardcoded information is kept up to date.

###### Description of changes

###### Things done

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238739
base-commit: 54b701f3f82b3a1ec42dfa9b9b9ba9994d3ca5b8
