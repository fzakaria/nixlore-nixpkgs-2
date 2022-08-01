From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libfido2: Add openssl to propagatedBuildInputs
Date: Mon, 01 Aug 2022 08:47:32 +0000
Message-ID: <184510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184510
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The pkgconfig requires `libcrypto`. In the minimal `systemdStage1`, `openssl` isn't pulled in by existing dependencies so the probe for `libfido2` fails:
```console
$ nix-shell -A systemdStage1

[nix-shell:~/Git/nixpkgs]$ pkg-config --debug libfido2
[...]
Adding 'libfido2' to list of known packages
Searching for 'libfido2' requirement 'libcrypto'
Looking for package 'libcrypto'
Looking for package 'libcrypto-uninstalled'

[nix-shell:~/Git/nixpkgs]$ echo $?
1
```
So despite being enabled, FIDO2 support isn't actually built at all:
```console
$ nix-build -A systemdStage1
/nix/store/zs5svndbbi0m6iygwnxw0xhn5vynk8jb-systemd-stage-1-250.4

$ ls result/lib/cryptsetup/
libcryptsetup-token-systemd-tpm2.so
```
After the change:
```console
$ nix-build -A systemdStage1
/nix/store/z1w0qwn5bz16i0qh41sf0ab7nlfgjy1m-systemd-stage-1-250.4

$ ls result/lib/cryptsetup/
libcryptsetup-token-systemd-fido2.so  libcryptsetup-token-systemd-tpm2.so
```
#179823 is required for TPM2 and FIDO2 support to be actually usable, but I think we can merge this now while that PR is being discussed.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux (on master)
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/184510
base-commit: 2a54df094687c557220b593d3d3d762b8beb092c
