From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Sat, 20 Aug 2022 11:22:44 +0000
Message-ID: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

*Expectation*: When building a kernel using `manualConfig`, OpenGL can be built when the option [`IA32_EMULATION`](https://www.kernelconfig.io/CONFIG_IA32_EMULATION?q=IA32_EMULATION&kernelversion=5.18.18&arch=x86) is yes.

*What actually happens*: OpenGL insists that `IA32_EMULATION` is no with an error message `Option driSupport32Bit requires a kernel that supports 32bit emulation`.

*Description of the PR*: Update the OpenGL package to use `requiredKernelConfig` to check 32bit emulation support. Most packages, e.g. [`zram`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/zram.nix#L122) and [`systemd`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L566) use this (seemingly) newer approach, and I imagine that OpenGL should be updated accordingly.

*Related links*: Discussion previously on a Russian Linux forum: [NixOS: dri 32 бит на своем ядре](https://www.linux.org.ru/forum/general/16714583)

Things I haven't checked:
* if there is any problem with other platforms than Linux
* if this conflicts with some other build process in which the kernel is not built (i.e., is `kernelConfig` always available)

Note: `pkgs.stdenv.isx86_64` check is redundant when checking for the `IA32_EMULATION` option, as the option depends on [`CONFIG_X86_64`](https://www.kernelconfig.io/CONFIG_X86_64?kernelversion=5.18.18) being true.

Also, please do squash the commits for me if you end up merging.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187588
base-commit: 35b1e2eab799198742b82bac85742328b18bd9ee
