From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jadx: 1.2.0 -> 1.3.0
Date: Thu, 02 Dec 2021 21:05:27 +0000
Message-ID: <148331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148331
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Update `jadx` to `1.3.0`](https://github.com/skylot/jadx/releases/tag/v1.3.0).

The `jadx` derivation uses a fixed output derivation to cache the Maven dependencies and to construct a local Maven repository from the cache which lives in the Nix store. Apparently, however, Gradle won't cache *all* transitive dependencies. In the case of this update, the [`org.jetbrains:annotations:22.0.0` dependency of `io.github.skylot:raung-common`](https://github.com/skylot/raung/blob/d53d83a8fc28c30ab2e417947ee76e44d426dc24/raung-common/build.gradle.kts#L8) won't get cached. To make the dependency available in the final derivation, we patch the `build.gradle` and run Gradle again. In the previous `1.2.0` release this wasn't necessary because `raung-common`—entirely by chance—used the same version of the `org.jetbrains:annotations` dependency.

I'm aware that this is hacky but, to be honest, the entire approach is probably a bit of tinkering 🙃

Thanks @Trundle for helping out 🙏🏻.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148331
base-commit: 375fc047da9524521245e595ea0117a4429d2c9d
