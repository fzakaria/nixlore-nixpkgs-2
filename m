From: "asfishman" <asfishman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openblas: 0.3.13 -> 0.3.15
Date: Mon, 07 Jun 2021 19:15:32 +0000
Message-ID: <126114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126114
X-GitHub-Login: asfishman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Openblas version 0.3.13 and 0.3.14 fails to properly identify the architecture on some ARMV8 systems. This is documented in the openblas change log for version 0.3.15 as a bugfix for ARM64 archs: https://github.com/xianyi/OpenBLAS/blob/v0.3.15/Changelog.txt#L40

The fix changelog note reads:

> fixed a segmentation fault in DYNAMIC_ARCH builds (reappeared in 0.3.14) 

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Ubuntu 18.04 multiuser nixpkgs
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126114
base-commit: f63332768e57b6d04625e1c930a51185b69ee067
