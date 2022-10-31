From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] linuxKernel.kernels: updates
Date: Mon, 31 Oct 2022 11:44:17 +0000
Message-ID: <198777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198777
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- linux: 5.10.150 -> 5.10.152
- linux: 5.15.75 -> 5.15.76
- linux: 5.4.220 -> 5.4.221
- linux: 6.0.5 -> 6.0.6
- linux-rt_5_10: 5.10.145-rt74 -> 5.10.152-rt75
- linux/hardened/patches/5.10: 5.10.150-hardened1 -> 5.10.152-hardened1
- linux/hardened/patches/5.15: 5.15.75-hardened1 -> 5.15.76-hardened1
- linux/hardened/patches/5.4: 5.4.220-hardened1 -> 5.4.221-hardened1
- linux/hardened/patches/6.0: 6.0.5-hardened1 -> 6.0.6-hardened1

Additionally, this reverts the revert of the `pahole` bump, since 5.10 should be
fixed now, and I also cherry-picked #198666 into this tree to ease testing.

- Revert "Revert "pahole: 1.23 -> 1.24""
- linux: Set CONFIG_NO_HZ_FULL=y.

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/198777
base-commit: 07912c408a223a18475e767dcf04fea8f5f1e140
