From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] sigtool: 4a3719b4 -> 2a13539d
Date: Sat, 18 Sep 2021 18:38:31 +0000
Message-ID: <138453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This draft PR proposes updates to `darwin.sigtool` based on recent upstream development. It is being prepared in anticipation of a forthcoming upstream release (see thefloweringash/sigtool#2) and to facilitate broader testing of the new version against the rest of nixpkgs.

Key changes in this new version of `sigtool`:

1. Replace the old sigtool `codesign.sh` wrapper script with a new `codesign` driver program implemented directly in C++, hopefully with good drop-in compatibility for various common uses of Apple's original `codesign` binary.
2. Add limited support for Apple's "entitlements" system, which is used by, e.g., `qemu`, to access certain `*-darwin` features like `Hypervisor.framework`.
3. Various other contributed improvements.

CC: @thefloweringash

Also potentially relevant to: #130132, #135877.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Other notes

Since `sigtool` is used by `darwin.stdenv`, I anticipate that this or successor PRs will likely require a Darwin mass-rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138453
base-commit: 6a836f785b7c1cab199f54c158d368ea540ba713
