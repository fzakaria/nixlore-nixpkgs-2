From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustPlatform: forward unpack hooks to cargo fetch
Date: Tue, 14 Mar 2023 00:29:36 +0000
Message-ID: <221093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221093
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Sometimes it's more ergonomic to set up the build environment in hooks, to add to the default behaviour rather than replacing it.  It's very surprising that the fetcher works fine with a custom `unpackPhase`, but not with custom `preUnpack` or `postUnpack`.

Packages that use `preUnpack` or `postUnpack` and Cargo FODs seem to be very rare.  I searched Nixpkgs for files containing one of `cargoHash`, `cargoDeps`, and `cargoSha256`, and one of `preUnpack` or `postUnpack`, and only found two such packages: `python3.pkgs.tokenizers` and `rustdesk`.  Neither of their Cargo FOD hashes are affected by this change.  So if that's any indication, we're unlikely to be breaking many out-of-tree hashes with these changes either.

Here's an [example](https://spectrum-os.org/git/nixpkgs/tree/pkgs/applications/virtualization/cloud-hypervisor/default.nix?h=wayland#n24) of where this is useful.  I want to apply a patch to a crate dependency, so I patch the program to use a local crate override, then unpack the crate in `postUnpack`.

###### Things done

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221093
base-commit: a9afcd204122f52cb2d6cbcceb5fbaeeaa4b6411
