From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pcre: fix hardwired reference to /usr/bin/file in configure
Date: Thu, 31 Mar 2022 07:36:33 +0000
Message-ID: <166539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166539
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script that ships with pcre expects to be able to use
"file", via the hardwired path "/usr/bin/file".  When cross-compiling
in a sandboxed build this will cause it to mis-detect the ability to
create shared libraries.

Let's fix this, and perform the substitution only for cross compiles,
in order to avoid a mass-rebuild.

Currently this problem is preventing Hydra from generating the
bootstrap tarball for mips64el-linux-gnuabi64.

###### Description of changes

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] mips64-linux-gnuabi64, cross from x86_64-linux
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

The configure script that ships with pcre expects to be able to use
"file", via the hardwired path "/usr/bin/file".  When cross-compiling
in a sandboxed build this will cause it to mis-detect the ability to
create shared libraries.

Let's fix this, and perform the substitution only for cross compiles,
in order to avoid a mass-rebuild.

Currently this problem is preventing Hydra from generating the
bootstrap tarball for mips64el-linux-gnuabi64.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166539
base-commit: 36436ac2feb0f0e25bda6c40f447066dcece5d38
