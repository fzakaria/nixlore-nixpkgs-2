From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rio: update version and hashes
Date: Wed, 11 Oct 2023 11:13:20 +0000
Message-ID: <260413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260413
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Related
Coming from https://github.com/NixOS/nixpkgs/pull/260312. Sorry for the massive pings! I chose the wrong destination branch and then the pings came all in...

That's my first contribution which should basically just bump up the `rio` package but if I'm running its test with `ix-build --attr pkgs.rio.passthru.tests` then I'm getting the following error message:
```nix
error: package `copa v0.0.22 (/build/source/copa)` cannot be built because it requires rustc 1.72.1 or newer, while the currently active rustc version is 1.72.0

error: builder for '/nix/store/rvgpqzkpblpi340rwnw9sc5f023bwmsw-rio-0.0.22.drv' failed with exit code 101;
       last 10 log lines:
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/rio-0.0.22-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > Executing cargoBuildHook
       > ++ env CC_x86_64-unknown-linux-gnu=/nix/store/18bs92p6yf6w2wwxhbplgx02y6anq092-gcc-wrapper-12.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/18bs92p6yf6w2wwxhbplgx02y6anq092-gcc-wrapper-12.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/18bs92p6yf6w2wwxhbplgx02y6anq092-gcc-wrapper-12.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/18bs92p6yf6w2wwxhbplgx02y6anq092-gcc-wrapper-12.3.0/bin/c++ cargo build -j 16 --target x86_64-unknown-linux-gnu --frozen --release --no-default-features --features=x11,wayland
       > error: package `copa v0.0.22 (/build/source/copa)` cannot be built because it requires rustc 1.72.1 or newer, while the currently active rustc version is 1.72.0
       >
       For full logs, run 'nix log /nix/store/rvgpqzkpblpi340rwnw9sc5f023bwmsw-rio-0.0.22.drv'.
error: 1 dependencies of derivation '/nix/store/5mmzj3bfazbhy1x02m5bmm7wylmjcw5v-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ic27ahkkk1mziabp7csn017ap5zaydvn-nixos-system-machine-23.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jn9gj8xd5944fsws2lwdrcmg809ckg6b-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8ck01l334jahf5fpz265r80kr1d2fmb6-nixos-test-driver-terminal-emulator-rio.drv' failed to build
error: 1 dependencies of derivation '/nix/store/65ahyi3r3gy2492204bsf0ck6za1faxh-vm-test-run-terminal-emulator-rio.drv' failed to build
```
May I ask what I should do or how I can fix this?

## Description of changes

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/260413
base-commit: 9c3161a1b5b7724abe2c922736a117e262624c2f
