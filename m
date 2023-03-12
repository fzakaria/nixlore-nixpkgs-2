From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sdrangel: fix darwin build
Date: Sun, 12 Mar 2023 20:52:22 +0000
Message-ID: <220893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220893
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
This makes a few fixes in order to get sdrangel to build and run correction on aarch64-darwin.

1. QtWebEngine has had a fix in #118084 in order to fix version mismatches in Qt, but this fix was introduced inside a conditional block only applying it on linux. This makes the fix available to other platforms as well, while not causing any rebuilds for linux platforms (by preserving the whitespace content of the linux derivation inputs)
2. OpenCV3 was building without Video IO on darwin. OpenCV4 had the right configuration, but not v3. I added the right dependencies and it now builds correctly.
3. A few dependencies were marked as `platforms = platforms.linux`, since they build correctly on darwin, I upgraded their platform metadata to `platforms.unix`

I have tested applying #220746 as well (another sdrangel fix PR), and it builds correctly in both platforms.

- Built on platform(s)
  - [x] x86_64-linux (no changes, same derivation)
  - [x] aarch64-linux (no changes, same derivation)
  - [ ] x86_64-darwin (qtwebengine is marked as broken, and doesn't build)
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? No
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220893
base-commit: a65bb07a66247114d20fb457bb18e732f9717b2e
