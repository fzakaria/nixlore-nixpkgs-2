From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Wed, 05 Jul 2023 13:06:36 +0000
Message-ID: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation

Goals:
 - make Nix more configurable. (personally I don't want to have anything `nix-channel` related on my system)
    - will follow up with actual additions / changes later
 - make modules easier to read
 - improve portability

For these goals it makes sense to clean up the "nix-daemon" module so that we have fewer responsibilities in each file.
This makes maintenance easier, including nix-darwin as well (after triaging their own module that was based on this one). After this, the modules that were factored out all happen to be very portable...

###### Description of changes

Move some definitions around.

`nix-daemon.nix` contained a lot of things that weren't the daemon. That's significantly reduced now (although admittedly not zero, and that's ok).
It does not make real changes to the resulting system configuration.
The only change that's close to "real" is splitting an activation script part into two parts: `nix` and `nix-channel`, rather than just `nix`. Other than that, the generated system derivations are unmodified.

Line count has increased due to typical per file overhead, but the smaller modules are easier to understand, so that's a big win.

Best reviewed per commit.

:speaker::notes:  _I don't like big modules and I don't think we should lie._

###### Things done

:heavy_check_mark: Double checked that I didn't accidentally remove a definition.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241690
base-commit: 0ad0cc50395a085200bd7901258118e75a1c63ba
