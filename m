From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Systemd optional deps
Date: Mon, 20 Feb 2023 00:10:12 +0000
Message-ID: <217249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Allow to slim down the systemd build by:

- Making ACL (access control list) support via `libacl` optional;
- Making Linux Audit Framework integration optional;
- Making kmod/modprobe integration optional;
- Making IDN (Internationalized Domain Names) support via `libidn2` optional;
- Making PAM (Pluggable Authentication Module) stack integration optional;
- Fix the `systemd-initrd-simple` test

Fixes #216461

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] ~For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))~ Testing on NixOS.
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

###### Test suites
Tests were executed from the current `master` branch with my commits cherry-picked on top in order to avoid some broken state in the current `staging`.

Test logs are uploaded to pastebin due to their massive size and GH limits
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.hibernate-systemd-stage-1](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/hibernate-systemd-stage-1.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.initrdNetwork](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/initrdNetwork.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.bcache](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.bcache.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.bcachefsEncrypted](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.bcachefsEncrypted.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.bcachefsMulti](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.bcachefsMulti.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.bcachefsSimple](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.bcachefsSimple.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.btrfsSimple](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.btrfsSimple.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.btrfsSubvolDefault](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.btrfsSubvolDefault.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.btrfsSubvolEscape](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.btrfsSubvolEscape.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.btrfsSubvols](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.btrfsSubvols.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.encryptedFSWithKeyfile](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.encryptedFSWithKeyfile.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer.fullDiskEncryption](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/installer.fullDiskEncryption.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-btrfs-raid](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-btrfs-raid.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-luks-fido2](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-luks-fido2.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-luks-keyfile](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-luks-keyfile.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-luks-password](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-luks-password.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-luks-tpm2](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-luks-tpm2.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-modprobe](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-modprobe.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-shutdown](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-shutdown.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-simple](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-simple.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-swraid](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-swraid.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-vconsole](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/systemd-initrd-vconsole.log)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217249
base-commit: a9f42c3e95492ddf4c4346f11b948be9406012f4
