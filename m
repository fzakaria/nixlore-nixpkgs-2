From: "talw" <talw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcitx5-mozc: Build and install `mozc_emacs_helper`
Date: Wed, 15 Feb 2023 02:48:54 +0000
Message-ID: <216425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216425
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mozc_emacs_helper` is needed for emacs' `mozc.el` which adds support to use `mozc` input in emacs.  `mozc` already has support to building this, it is just a matter of invoking this.

`fcitx5-mozc` (just like `fcitx-mozc` or `ibus-mozc`) build `mozc` as part of their build.  In the case of `ibus-mozc`, `mozc_emacs_helper` was enabled, however for `fcitx5-mozc` it isn't.

As far as I can tell, one can not just install `ibus-mozc` just for the `mozc_emacs_helper` and also use `fcitx5-mozc`.  The reason is that `mozc` runs as a server globally on the system, and trying to use two different `mozc` at the same time will causes conflicts. i.e. the first program that invokes `mozc-server` wins, and the second program that tries to use it (with its differing version) gets an error.

I preferred to have this treatment uniform with `ibus-mozc`.  Over there the creation of this executable is not predicated by any boolean like `enableMozcEmacsHelper`, so it isn't here either.  If it should be behind an enabling variable, let me know.

###### Description of changes

Just like it is done for `pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix`:

1. Enabled the building of `mozc_emacs_helper`
2. Add an `install` invocation to copy the executable to `$out/lib/mozc`

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216425
base-commit: 6d33e5e14fd12f99ba621683ae90cebadda753ca
