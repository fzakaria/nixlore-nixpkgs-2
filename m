From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP kernel modules: mkDerivation -> buildModule
Date: Fri, 10 Dec 2021 18:00:48 +0000
Message-ID: <150103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150103
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP, I have a bunch of TODO(berdario) comments to remove...

@lovesegfault 's idea of being strict with the inputs means that we either:
- add as possible input attrs the env variables that are used for every module
- or we change them to integrate the env variables in the appropriate phase script.

I tried the latter (see pkgs/os-specific/linux/can-isotp/default.nix )but this is a quite annoying change to replicate across all of our modules. The [original change](https://github.com/berdario/nixpkgs/commit/0d7efd54bb325b8b0e55028349f895f0d3d395e5#r61620480) might be much easier to implement

also, example of a kernel module which does not actually have kernel.moduleBuildDependencies among its buildInputs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/akvcam/default.nix

###### Motivation for this change

Factor out the most common bits of configuration for Kernel modules. specifically, make flags might need to be reused en-masse when a different compiler is being used (or similar change). Having common flags specified in a `buildModule` lambda should help with this.

Also, documenting this, and providing it as the main way to implement/add new kernel modules might help to avoid copypasting  a bunch of boileraplate.

###### Things done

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150103
base-commit: 2a89cb4c1bc625343ecc9adff0e4dd4dd4d427b6
