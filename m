From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Sat, 19 Feb 2022 00:21:47 +0000
Message-ID: <160802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds support for using a statically-linked build of QEMU without any intermediate wrapper to the binfmt-misc integration in NixOS. It also enables the "F" (fix binary) flag, allowing chroot into a foreign root filesystem without first having to make the interpreter available inside the rootfs. This fixes #160300 so foreign chroots "just work."

To use the statically-linked QEMU, set `boot.binfmt.preferStaticEmulators = true;`.

Currently, `qemu-user-static` is built with musl and has a couple of hard-to-debug problems. When building `coreutils` for aarch64-linux on x86_64-linux with it (see #143060 for background), <s>all tests pass except for `test-free` where it segfaults</s> the tests become stuck. Other distros ship `qemu-user-static` with static glibc. To prevent introducing new breakages, this PR keeps the dynamically-linked QEMU as the default.

## How To Test

1. Run `nix-build -A nixosTests.systemd-binfmt`
	- The `chroot` test is added which makes use of the new `qemu-user-static`
2. Activate a config with this PR applied
3. Confirm that `nix-build --system aarch64-linux -A hello --check` works
4. Activate a config with `boot.binfmt.preferStaticEmulators = true;`
5. Open `/etc/nix/nix.conf` and observe that `extra-sandbox-paths` is now empty
	- Yay purity!
6. Confirm that `nix-build --system aarch64-linux -A hello --check` still works
	- Sadly `nix-build --system aarch64-linux -A coreutils --check` doesn't work now
7. Try chrooting into [ArchLinuxARM-aarch64-latest.tar.gz](http://os.archlinuxarm.org/os/ArchLinuxARM-aarch64-latest.tar.gz)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160802
base-commit: 500b40a755ac8141565baf56b52fe40fbd39bb58
