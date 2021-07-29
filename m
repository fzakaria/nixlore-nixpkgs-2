From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [21.05] Backport flameshot update from 0.9.0 -> 0.10.1
Date: Thu, 29 Jul 2021 10:42:06 +0000
Message-ID: <131938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131938
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update flameshot from 0.9.0 to 0.10.1. Currently 0.9.0 in nixos-21.05 segfaults under specific (but not uncommon) conditions—see https://github.com/flameshot-org/flameshot/issues/1730 and https://bugs.debian.org/991320. The fixes are in 0.10.1 but not in 0.10.0.

Backports #130631 and #131536, cherry-picking 7937fef and 8963fb9 respectively.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131938
base-commit: f90d817036015164f606b0dd9a9fbbcdd90c9b38
