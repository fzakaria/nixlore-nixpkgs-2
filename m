From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doc: rewrite customizing-packages section
Date: Thu, 20 Oct 2022 17:53:54 +0000
Message-ID: <196955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196955
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Follow-up from https://github.com/NixOS/nixpkgs/pull/196274

Currently the section about customizing packages contains a number of problems:

* Refer to global nixpkgs options, like `nixpkgs.config.firefox.enableGoogleTalkPlugin`, which do not exist anymore.
* Refer to `packageOverrides`, for which [overlays is a better alternative](https://github.com/NixOS/nixpkgs/issues/43266).
* Did not refer to NixOS modules that provide `.package` options, which is a safer alternative than `overlays` or `packageOverrides`.
* Did not contain practical use-cases that most users would want to use the section for.

Because I was a bit hesitant to make a lot of small changes to the section, I wanted to start from scratch. I wrote a blog post about this topic instead: https://bobvanderlinden.me/customizing-packages-in-nix/

It was read quite a bit and I got feedback from different sources:

* https://discourse.nixos.org/t/customizing-packages-in-nix/22523
* https://www.reddit.com/r/NixOS/comments/y6hwwb/customizing_packages_in_nix/
* https://www.reddit.com/r/Nix/comments/y6hj48/customizing_packages_in_nix/
* https://lobste.rs/s/qgvgxv/customizing_packages_nix

The goal always was to improve the documentation of Nix itself instead making the information scattered across blogs. This PR is the result. I changed the post a bit in this PR so that it fits in the manual better.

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196955
base-commit: b7d8c687782c8f9a1d425a7e486eb989654f6468
