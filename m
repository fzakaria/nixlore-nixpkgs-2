From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acpi_call: 1.2.1 -> 1.2.2
Date: Tue, 24 Aug 2021 18:38:03 +0000
Message-ID: <135582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135582
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**This needs to be backported, because it contains a fix for Thinkpad users using Linux 5.13 on NixOS 21.05.**

Thinkpads pull in the `acpi_call` out-of-tree module for power management via [nixos-hardware](https://github.com/NixOS/nixos-hardware/blob/master/common/pc/laptop/acpi_call.nix).  The 1.2.1 version of `acpi_call` is unfortunately incompatible to Linux 5.13 and will cause a [null pointer dereference](https://github.com/mkottman/acpi_call/issues/96) in the kernel.

This was [fixed](https://github.com/nix-community/acpi_call/commit/48011f82726c263f49a2b9ca3d9f674bdb4cfd22) in `acpi_call` 1.2.2.

I'm running the update `acpi_call` module on the Thinkpad I'm writing this on.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135582
base-commit: f28c62759ba771c8f6a26d4ae41214c62d7a6529
