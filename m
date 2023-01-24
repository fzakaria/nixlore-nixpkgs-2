From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] hardening flags: add `FORTIFY_SOURCE=3` support
Date: Tue, 24 Jan 2023 22:33:58 +0000
Message-ID: <212498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212498
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://developers.redhat.com/articles/2022/09/17/gccs-new-fortification-level

GCC 12 makes available the new `-D_FORTIFY_SOURCE=3` mode, which significantly improves coverage over the existing protections. Other distributions have reportedly already enabled the flag universally with few problems. It would be nice to be ready to enable this flag once we've switched to GCC 12 as our default compiler.

The problem in doing this however is that the existing hardening flag mechanisms are based around flags being purely boolean and independent - we've never had to handle flags with multiple modes before.

After a lot of thought, what I've done here is to introduce a new flag, `fortify3`. `fortify` continues to mean `FORTIFY_SOURCE=2` mode - its behaviour remains unchanged for backwards compatibility. There are a couple of special handling rules to deconflict the meaning of the two:

 - When specifying `fortify3` in a _positive_ sense (i.e. `hardeningEnable`, `defaultHardeningFlags`, `NIX_HARDENING_ENABLE`), `fortify3` _supersedes_ plain `fortify`.
 - When specifying `fortify` in a _negative_ sense (i.e. `hardeningDisable`, `hardeningUnsupportedFlags`, `hardening_unsupported_flags`), `fortify` _implies_ that `fortify3` should also be disabled.

Interestingly, the "negative" rule has to be implemented twice, once at the nix-level for `hardeningDisable` and once at the bash-level for `hardening_unsupported_flags`.

In this PR, `fortify3` is then added to `hardeningUnsupportedFlags` for all compilers but GCC 12 (importantly also the bootstrap compilers). According to the above article, clang also supposedly supports `FORTIFY_SOURCE=3`, but reliable information on clang's fortify-support at any level is very hard to come by so I'm not going down that rabbit hole.

I've done a lot of building on nixos x86_64 with this:
 - as-is, everything disabled (came across no failures)
 - `fortify3` enabled by default (came across no failures)
 - `fortify3` enabled by default & default compiler GCC 12 (a couple of failures, fixes included)

I was very surprised at how ready both GCC 12 and `fortify3` support appear to be, at least for nixos x86_64.

I also built a substantial amount on x86_64 darwin, including packages using `gccStdenv`, not finding any breakages.

This PR itself shouldn't change how any packages are built as it neither adds `fortify3` to the `defaultHardeningFlags` or has a default compiler that supports `fortify3`, but once we're ready we'll have to add a straightforward commit such as https://github.com/risicle/nixpkgs/commit/665b35484910bc1671c5d519212a8472d9e8ed98 to do so (:point_left: consider testing with this cherry-picked on top)

Edit: have also built some `pkgsMusl`, `pkgsStatic` and `pkgsCross.aarch64-multiplatform` packages on x86_64 linux under various configurations of compiler/`fortify3`-enablement/disablement.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212498
base-commit: a9a713c9accb9bab9683502662ec6ca9c667d7ff
