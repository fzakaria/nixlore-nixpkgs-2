From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libuiohook: init at 1.2.2
Date: Sat, 16 Jul 2022 00:08:03 +0000
Message-ID: <181660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181660
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[libuiohook](https://github.com/kwhat/libuiohook) is a library that allows capturing of mouse/keyboard input events on an X11 system.

This is my first NixOS package addition!

This PR:

* inits libuiohook at 1.2.2.
* adds `anoa` (myself) as a maintainer of this expression.
* adds a NixOS test at `tests/libuiohook.nix` which runs the compiled `uiohook_tests` binary.

After talking with some folks in [#dev:nixos.org](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$Qq_Z5pM4JthHpycyItTu2WT_j5-8wEtw64yEfoSwnw8?via=nixos.org&via=matrix.org&via=nixos.dev), we concluded that the best way to test this package would be to add a separate "test" output, which would install the `uiohook_tests` binary under `/share`.

The NixOS test could then install the "test" output and run the binary, without the casual user needing to have it installed. The only downside is that the test binary is still built even if the "out" output is specified. But it's fairly quick to build, so hopefully that isn't much concern.

###### Things done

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181660
base-commit: 2e3f6efdeda4cfff0259912495761885d8bee74a
