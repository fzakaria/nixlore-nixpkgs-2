From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linux_testing_bcachefs: Bump patch version
Date: Fri, 25 Mar 2022 15:27:53 +0000
Message-ID: <165763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165763
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, bcachefs in nixpkgs can panic in certain cases, when the file system has subvolumes (or snapshots, which are based on subvolumes).

In particular, I have found that installing nixos caused this panic to happen reliably.

More information about the panic in question:
https://lore.kernel.org/all/bc622d24-9fad-7b3-22cb-da4bf2dd32d@ewheeler.net/T/

This issue has already been fixed upstream

###### Description of changes

- The version of the linux_testing_bcachefs package was bumped to the latest revision when I created this patch (c38b7167aa5f3b1b91dcc93ade57f30e95064590)
- linux_testing_bcachefs is based on 5.16 now, as upstream moved to that branch
- As per the comment in pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix, bcachefs-tools was updated to the latest version as well.

Reading through the commit titles, it appears that the new changes are mostly various bugfixes.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable: Installed and booted a NixOS system with the new patch version
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165763
base-commit: f76dd8bd24b3e3017980afa63fa07f9162f681d7
