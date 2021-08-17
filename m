From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] SerAPI + Alectryon
Date: Tue, 17 Aug 2021 14:55:08 +0000
Message-ID: <134454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134454
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package SerAPI (in `coqPackages`) and Alectryon (in `python3Packages`).

I didn't add a dependency from Alectryon (which isn't in `coqPackages`) to SerAPI (this is only a runtime dependency anyway) to allow the user to select the version of Coq they want more easily.

I tested this on a small example with Coq 8.10 to 8.13.

The only issue I have detected is that Alectryon copies assets from the installation directory. But because this directory is in read-only mode, the files do not have write permissions after the copy, and Alectryon fails at the next run because of this (cc @cpitclaudel).

Closes https://github.com/ejgallego/coq-serapi/issues/241

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @nyraghu @Ptival @vbgl @siraben

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134454
base-commit: 6bb9ad36c526261a05587c261c5fe9ebbc010ef6
