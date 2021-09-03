From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wafHook: always enable parallel building
Date: Fri, 03 Sep 2021 23:02:15 +0000
Message-ID: <136641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136641
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #136368.

Basically, `wafHook` uses all available cores for building when `enableParallelBuilding=false` or unset and ignores `NIX_BUILD_CORES` (or `nix-build --cores <N>`).

The suggestion in https://github.com/NixOS/nixpkgs/issues/136368#issuecomment-910175545 would have set all builds sequential unless `enableParallelBuilding=true`. This would have caused follow-up changes to several pkgs as indicated in the issue. Furthermore, the [recommendation](https://nixos.org/manual/nixpkgs/stable/#attributes-affecting-build-properties) seems to prefer parallel building if the build system has good support for it.

This PR instead mimics the implementations of e.g. `cmake` or `meson` and sets `enablesParallelBuilding=1` if it has not been set otherwise. Dependent packages do not have to be modified, but would correctly honor `NIX_BUILD_CORES`.

The disadvantage of this proposal is that the build uses all available cores if `enableParallelBuilding` is explicitly set to `false`.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136641
base-commit: 617d1d1f174b684df15cb715088e60940a800ce8
