From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesonEmulatorHook: fix canExecute safety assertion
Date: Mon, 19 Jun 2023 22:26:00 +0000
Message-ID: <238654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238654
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the throw codepath will never be hit. Specifically it doesn't guard against a misuse of the hook:

    pkgsCross.aarch64-multiplatform.mesonEmulatorHook # this should fail
    pkgsCross.aarch64-multiplatform.buildPackages.mesonEmulatorHook # this should (and does) succeed

The check sort of worked to guard against use in situations where the hook wasn't misplaced between nativeBuildInputs and buildInputs, but the build platform was actually able to execute binaries built for the host platform.

This worked because nativeBuildInputs would first of all need to evaluate pkgsHostTarget.mesonEmulatorHook in order to access the spliced derivation it wants, pkgsBuildHost.mesonEmulatorHook. For this, you'd need to pass the if expression, at which point buildPlatform and targetPlatform would match the build and target platform of the derivation that uses the hook. Consequently the check is “correct”, since it is its build platform that needs not to be able execute stuff built for its host platform.

The target platform is technically wrong here, but it works out since (at least currently) in nixpkgs either build and host or host and target platform are equal. When doing the check in pkgsHostTarget, target and host platform are equal.

However, this is a kind of incomprehensible rube goldberg machine, let's some mistakes slip through the cracks and relies on implementation details of splicing.

To alleviate this, we do the following:

- We move the check _into_ the derivation. By doing the check when obtaining the file for the setup hook and not before calling `makeSetupHook`. This means that we can force `mesonEmulatorHook` even if forcing `mesonEmulatorHook.outPath` would throw. This ensures that splicing can work even if the some of the derivation variants would fail to evaluate.

- Since splicing works now, we can no longer have to do the check “globally” before splicing happens. This means we can use the setup hook derivation's own platforms. buildPlatform is irrelevant here, since this is only the platform on which the shell script is put together. hostPlatform matters, since it is were the setup hook is executed later (i.e. the using derivation's build platform). target platform is the platform the adjacent meson builds executables for, i.e. the platform we may need to emulate for.

To verify this change, I have evaluated all derivations using mesonEmulatorHook in `pkgsCross.aarch64-multiplatform` before and after this change. The hashes don't change.

###### Description of changes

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238654
base-commit: 69d4b019e2c1d9d4d4fb073bc5db5f01c5f912de
