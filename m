From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tree-sitter: Update grammars
Date: Thu, 18 May 2023 14:54:14 +0000
Message-ID: <232633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232633
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR updates the grammars as instructed by

https://github.com/NixOS/nixpkgs/blob/41beb4852c2ab44aceeb7ffc6aa9df61040ef613/pkgs/development/tools/parsing/tree-sitter/default.nix#L28-L32

**Update**

It turned out that `tree-sitter-sql` cannot be built anymore. The reason is that maintainers of that repository decided to move generated parser into a separate branch (see for details:https://github.com/DerekStride/tree-sitter-sql/pull/100).

This PR allows for specifying an optional parameter `branch` when defining the list of tree-sitter grammars that will be used when fetching grammar parser.

*Details*: If `branch` key is specified then there is an additional call made to github api to fetch latest commit for the provided branch. It is then passed to `nix-prefech-git` as `rev`. Otherwise the behavior remains the same. I couldn't simply alter `nix-prefetch-git` invocation as the `branch-name` argument is only used there to checkout to a specific branch locally (without tracking the upstream).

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232633
base-commit: 1eae9f8f1b6a444b15d9037d4b8f2ca7da045a3f
