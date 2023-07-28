From: "skyfmmf" <skyfmmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stgit 2.3.0 -> 2.3.2
Date: Fri, 28 Jul 2023 11:52:00 +0000
Message-ID: <245862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245862
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Update stgit to 2.3.2 fixing some smaller issues and updating dependencies. One of the released fixes allows to remove a patch we needed. Release notes: https://github.com/stacked-git/stgit/releases/tag/v2.3.1, https://github.com/stacked-git/stgit/releases/tag/v2.3.2

Additionally (in separate commits) address a few comments that were made on the PR updating stgit to 2.3.0 (https://github.com/NixOS/nixpkgs/pull/205220) after it was merged:
- Use libiconv instead of darwin.libiconv
- As @SuperSandro2000 often commented in that PR, redefining phases is not optimal (it does not include the makeFlags automatically, I forgot to runHooks, etc.). This was done because the default Rust build hooks just ignore everything related to Makefiles. However, I now found a way to run the default phases from stdenv (basically running make with a set of flags) instead of the special Rust ones. This makes the whole definition a lot cleaner because no phase is being redefined as a script anymore.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable: (checkPhase runs the extensive test suite and I tested a few commands locally)
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245862
base-commit: ffa1aa10dd5a7a8e04c34da0843723fe00b61658
