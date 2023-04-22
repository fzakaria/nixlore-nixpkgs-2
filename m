From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Sat, 22 Apr 2023 18:52:44 +0000
Message-ID: <227666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR is solving the problem with different approaches of nixpkgs vs Android SDK to deliver the packages. Android SDK fetches the newest packages, via XML files, and let the user install them, but it'll not remove the packages that are not available in those XML files, so those old packages could co-exist with the new ones, but in our approach in nixpkgs, the user doesn't have access to the old packages, that are not available in the XML files.

With this PR I targeted that problem, also to show this approach in action, **I updated packages** using this new methods.

Therefore, in these changes the `mkrepo.rb` file will receive the old `repo.json` file via `STDIN`, then expire packages that are removed from the XML files more than two years ago, then merge the old JSON with the new ones, the ones that are fetched from the XML files.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227666
base-commit: 15dc18849a3b95e933c99fe4685a00a8f391761a
