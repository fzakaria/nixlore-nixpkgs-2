From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udisks: move util-linux to buildInputs
Date: Sun, 16 Jan 2022 21:25:24 +0000
Message-ID: <155261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155261
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`udisks` fails to cross compile because `util-linux` is in `nativeBuildInputs`  instead of `buildInputs`.
```
checking for polkit-agent-1 >= 0.102... yes
checking for gudev-1.0 >= 165... yes
checking for gmodule-2.0... yes
checking for blockdev >= 2.25... yes
checking for libatasmart >= 0.17... yes
checking for mount >= 2.18... no
configure: error: Package requirements (mount >= 2.18) were not met:

No package 'mount' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables LIBMOUNT_CFLAGS
and LIBMOUNT_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
builder for '/nix/store/sblx5ydnzclv2lbp935g2l0hcsjqwbk1-udisks-riscv64-unknown-linux-gnu-2.9.4.drv' failed with exit code 1
error: build of '/nix/store/sblx5ydnzclv2lbp935g2l0hcsjqwbk1-udisks-riscv64-unknown-linux-gnu-2.9.4.drv' failed
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] riscv64-linux (cross)
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155261
base-commit: 74168b1feaf84b6ed4573e5adce7472b13791d8e
