From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging-next] firefox: use rustc.llvmPackages.stdenv with LLVM bintools, fix deadlock
Date: Thu, 11 Nov 2021 06:47:01 +0000
Message-ID: <145459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145459
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #144670
ZHF: #144627

Follows https://github.com/NixOS/nixpkgs/issues/144670#issuecomment-965935482

**Update:** Currently we switch to `llvmPackages*.stdenv` with LLVM `bintools` to build firefox. LLVM and cc-wrapper are not touched.

**Outdated:**

In `clangUseLLVM` we explicit use FULL LLVM toolchain, we should not set `--gcc-toolchain` anymore.

Well, it seems cannot explain why LLVM 12 works when this option is provided. According [Clang 13.0.0 Release Notes](https://releases.llvm.org/13.0.0/tools/clang/docs/ReleaseNotes.html#modified-compiler-flags), there are some internal changes occurs on `-B` and `--gcc-toolchain`. In our case and some experiments, in LLVM 13, when `--gcc-toolchain` is specified, its include path will take precedence over `libc++` and mess up everything, no matter whether this option is before `-isystem` or after. I guess that we are just not expected to set `gcc-toolchain` in full LLVM toolchain usage but it used to work due to some magic.

Currently I just remove `--gcc-toolchain` from `llvmPackages_13.clangUseLLVM`, not any older version.
I checked that LLVM 12 with that option removed doesn't affect a simple hello-world build, but not sure if downstream packages still build. So I'm just not touching them.

After this PR, `firefox` builds and runs flawless for me.
Note that `clangUseLLVM` is currently only used by `firefox` and cross compilation, I think no other package is affected.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145459
base-commit: 631c3d7cb2be3267aae75035600d0b2074ea8248
