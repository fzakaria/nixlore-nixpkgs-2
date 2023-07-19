From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Wed, 19 Jul 2023 22:58:29 +0000
Message-ID: <244426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- bump to ~~`2088-august-2023-rc1`~~ `2188-november-2023-rc1` tag
- enable on aarch64-linux
  - I lack a system to test this properly: it should build, but requires OpenGL 4.1 which none of my ARM systems support
    - to be more specific, my hardware runs into this upstream issue if I try to fake my way past the OpenGL version requirement: https://github.com/OpenXRay/xray-16/issues/1296
- enable on x86_64 & aarch64 Darwin (can only test x86_64-darwin myself though)
  - I run into https://github.com/OpenXRay/xray-16/issues/1224 when using Clang, so need to force GCC stdenv.
    Based on the reports in that ticket also being on Ubuntu & FreeBSD w/ Clang, just hardcoding `gccStdenv` in general for now.
  - GCC build throw `runtime error: locale::facet::_S_create_c_locale name not valid` on startup, which is related to some locale interplay between GCC and Darwin AFAIU?
    Worked around by forcing `LC_ALL=C` in the wrapper, which at least lets it launch for now.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/311035f6-3f03-47dc-938b-23dc8f042cfb)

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244426
base-commit: ceede53bfa838590efe2d5885986788db2d0105a
