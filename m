From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] packagekit: 1.2.5pre -> 1.2.5.1pre
Date: Sat, 19 Feb 2022 03:30:58 +0000
Message-ID: <160829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160829
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Should resolve : https://github.com/NixOS/nix/issues/6096 ( PackageKit build fails using Nix 2.7-pre ).

Current builds of `packagekit` fail on Nix 2.7-pre, since `forceValue` function no longer provides default argument, and dependency on `nlohmann_json` is now required with certain `nix` headers.

NOTE: `nlohmann_json` dependency is handled conditionally, since it is only required by Nix 2.7-pre; but really this should be handled as a `propagatedBuildInputs` by Nix itself - the issue being that non-flake ( `nix-build` style ) builds won't necessarily have this defined for their internal `nix` derivation. For example if you were to use `nix` v2.6.0 + `nixpkgs-unstable` with an overlay of `nix = prev.nixUnstable;` - build fail over missing `nlohmann_json` headers ( yes I know the patches should handle this gracefully, but they don't; a separate issue ). I did not add any conditional logic to `top-level.nix` for passing of `nlohmann_json` - but because it is excluded from `buildInputs` it does not appear in `nix-store --query --tree ...;` which I'm calling "good enough"; feel free to add/move conditionals if you really care about the closure.

Also note that the `1.2.5.1pre` version I used here is "made up" - Since this was already a pre-release by PackageKit, my goal was just to make a version string which is distinct from the existing one. If this seems problematic or ill advised, feel free to modify it.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160829
base-commit: 059e01c69f8a134c8f72afbf9fbf49388babc70b
