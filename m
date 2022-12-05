From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport staging-22.11]: zfs: 2.1.6 -> 2.1.7
Date: Mon, 05 Dec 2022 17:17:14 +0000
Message-ID: <204659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204659
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Backport all changes so far to `pkgs/os-specific/linux/zfs/` (most importantly "zfs: 2.1.6 -> 2.1.7"). The list of changes was obtained with this command:
```sh
➤ git log --no-merges --oneline staging-22.11..master -- pkgs/os-specific/linux/zfs/
da053d008fb maintainers: remove and add hmenke
782d97768bc zfs: 2.1.6 -> 2.1.7
4236d385f98 zfsUnstable: 2.1.7-2022-10-27 → 2.1.7-2022-11-08
```
These changes were merged in the following PRs:

* #199291
* #204043
* #204262

I've run the following commands to build:
```sh
➤ nix-build -A zfs .

➤ nix-build -A linuxKernel.packages.linux_5_10.zfs .
➤ nix-build -A linuxKernel.packages.linux_5_15.zfs .
➤ nix-build -A linuxKernel.packages.linux_6_0.zfs .

➤ nix run nixpkgs#nixpkgs-review pr 204659
```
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204659
base-commit: d472122993f661ef18110ba97fb6e55588b50bc2
