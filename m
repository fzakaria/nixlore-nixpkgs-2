From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: Add enableFramePointer option
Date: Tue, 14 Feb 2023 17:13:55 +0000
Message-ID: <216341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216341
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Background
GCC started enabling -fomit-frame-pointer by default in 4.6 for -O1 and higher.
See https://gcc.gnu.org/onlinedocs/gcc-4.9.2/gcc/Optimize-Options.html

Compiling with -fomit-frame-pointer can make certain debugging and profiling tasks more complicated and inaccurate. Therefore it might be desirable to compile certain programs with -fno-omit-frame-pointer.
The recently released Fedora 38 adds frame pointer to all binaries (see https://lwn.net/Articles/919940/).

Using the configure flag --enable-frame-pointer, the default of GCC prior to 4.6 is reverted and it will not omit the frame pointer by default. This allows compilation of frame pointer-enabled packages without intrusive fiddling with compile flags.

Based on this, I'd say it makes sense to offer the option to enable frame pointers by default in GCC.

###### Description of changes
This PR add `enableFramePointer`as a GCC-level option that is *disabled by default* (therefore it should not affect anything by default).
Whether to it might make sense to enable frame pointers in GCC by default is a separate discussion.

Additional discussion:
* https://lwn.net/Articles/919940/
* https://rwmj.wordpress.com/2023/02/14/frame-pointers-vs-dwarf-my-verdict/
* https://news.ycombinator.com/item?id=34632677

I tested this change by compiling `nix` with a modified stdenv (using `overrideCC`) and subsequently comparing the flame graphs after running `perf record`. The recorded call graphs on frame pointer-enabled nix where noticeably more accurate than the DWARF call graphs, likely because of the deep stack frames during evaluation.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216341
base-commit: 8422db6f0da1b2e7920f1d0c3be4c2e583a497a1
