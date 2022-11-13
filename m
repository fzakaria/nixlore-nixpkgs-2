From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 13 Nov 2022 13:25:18 +0000
Message-ID: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR:
- Upgrades Flutter to 3.7.12, introducing support for the new dependency preloading mechanism used to ship dependencies of the Flutter tool in the SDK
- Takes control over engine artifact retrieval
  - Disables artifact updates, ensuring that the same artifacts shipped in the SDK release tarball are used by Flutter in every invocation
  - Removes dependencies on the FHS by patching prebuilt libraries and executables
- Improves `mkFlutterApp`
  - [Reduces (hopefully eliminates!) non-determinism](https://github.com/NixOS/nixpkgs/issues/211606#issuecomment-1521171576)
  - Refactors the dependency packaging to be reusable anywhere Dart is needed
  - Validates (and generates if missing) pubspec.lock files
  - Allows supplying custom pubspec.lock files
  - Splits debugging symbols into another output to reduce binary sizes
  - Adds a modular [package-based override system](https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1510437924) to allow Flutter packages to add dependencies and settings to application build environments
  - Renames it to `buildFlutterApplication` to fit in better with other framework derivation functions
- Improves target platform support
  - Moves the responsibility of providing Linux desktop dependencies from `mkFlutterApp` to the artifact derivations and wrapper, enabling building for Linux desktop during development
  - Removes the FHS for the Android SDK (Android SDK support should be and is implemented elsewhere, such as in [android-nixpkgs](https://github.com/tadfisher/android-nixpkgs))

Closes: #224090
Closes: #215754
Closes: #215537
Closes: #225627

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@ericdallo @babariviere

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201027
base-commit: 671e29a924fa788191597e8bdbee5385d1ff42c5
