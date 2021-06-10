From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] timeshift: init at 22.06.1
Date: Thu, 10 Jun 2021 13:48:30 +0000
Message-ID: <126481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Timeshift is commonly seen in Debian-based distros, and is enabled by default on Ubuntu and Linux Mint.

If applied, users will be able to restore their broken distros from timeshift snapshots.

closes #89348

I'm not sure if it's useful for NixOS users, since we already have a powerful package manager that does in-place snapshots and rollback for us. (There is a comment in the package request about the possible use case when updating to a new version.)
Nevertheless, nix users on other distros may find it helpful to be able to install this from Nix and to restore inside that distro or from NixOS.

###### To-do

*   The "periodic snapshot" functionality requires crontab access from superuser. (this can be disabled)
*    ~timeshift-gtk expects /etc/timeshift/timeshift.json or /etc/timeshift/default.json to exist before it starts. I'm not sure how other packages manage that.~ (Solved by `patching src/Core/Main.vala` with `substituteInPlace`)
*   The snapshot creation/restore functionality has not tested yet. It would be great to add corresponding NixOS tests.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126481
base-commit: e17f5dd411fb1390ece3ce3dc94d3944dc5bfae8
