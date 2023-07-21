From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Fri, 21 Jul 2023 19:31:57 +0000
Message-ID: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Instead of the platform, see `lib/systems/examples.nix` for examples (no pun intended).

Nowadays, most architectures supports `KBUILD_IMAGE` which is
set by the architecture-specific Makefile or can be overriden by the user

Before that, we were using Makefile install targets such as "uinstall" for uImage,
"zinstall" for zImage, etc.

This PR aims multiple delicate things:

- Expose `KBUILD_IMAGE` knob to build kernel with a desired image using the vanilla `install` Makefile target.
- Do not break backward compatibility with `lib/systems/examples.nix` until we phase them out by keeping an override knob for Makefile install targets and passing the legacy ones.
- Drop `installTarget` for `x86`, `aarch64-multiplatform`, `riscv64` as a first "target" in this PR.

Once, we are able to do this, phase 2 is to move up the knob into NixOS to offer the capability to choose the kernel image to advanced users, i.e. compressed or non-compressed kernel.

Phase 3 is to deprecate `lib/systems/examples.nix` when nixos-hardware is ready to receive them, we will do it with a proper deprecation notice, etc.

In the meantime, grabbing https://github.com/NixOS/nixpkgs/pull/239721 is interesting to test the effects of this PR for platforms that supports UEFI.

Expected results after some work:

- people can enjoy compressed kernels in NixOS on UEFI-enabled platforms.
- people can build kernels with less override shenigans.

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244706
base-commit: f5c8c3c410b13882cfd0a26d5a576dd01b671973
