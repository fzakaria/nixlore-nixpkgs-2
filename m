From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Thu, 16 Mar 2023 01:51:55 +0000
Message-ID: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[If `RUSTFLAGS` is set in the environment, Cargo will ignore `rustflags` settings in its TOML configuration.](https://doc.rust-lang.org/cargo/reference/config.html#buildrustflags)  So setting `RUSTFLAGS=-g` (like `separateDebugInfo` does) to generate debug info breaks dynamically-linked Rust packages on musl.  This breakage is visible for any packages that call into C dynamic libraries.  If the binary is linked directly to a C dynamic library, it will fail to build, and if it depends on a Rust library which links a C dynamic library, it will segfault at runtime when it tries to call a function from the C library.  I noticed this because `pkgsMusl.crosvm` is broken for this reason, since it sets `separateDebugInfo = true`.

It shouldn't be possible to end up with broken binaries just by using `RUSTFLAGS` to do something innocuous like enable debug info, so I think that, even though we liked the approach of modifying `.cargo/config` better at the time, it's become clear that it's too brittle, and we should bite the bullet and patch the compiler instead when targeting musl.  It does not appear to be necessary to modify the compiler at all when cross-compiling _from_ dynamically-linked musl to another target, so I'm only checking whether the target system is dynamically-linked musl when deciding whether to make the modification to the compiler.

This reverts commit c2eaaae50d66a933e38256bdf5a3ae43430592a3 ("cargoSetupHook: pass host config flags") (https://github.com/NixOS/nixpkgs/pull/198311), and implements the compiler patching approach instead, as originally proposed in https://github.com/NixOS/nixpkgs/pull/190796.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221413
base-commit: a8ddab03b5d18c283b497f86114cd63c7ef4ce09
