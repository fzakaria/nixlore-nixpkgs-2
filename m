From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] vscode-extensions: upgrade in batch
Date: Sun, 26 Mar 2023 22:12:17 +0000
Message-ID: <223308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223308
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I went through the list of vscode extensions and updated most of those that were just a simple `buildVscodeMarketplaceExtension` call without any patches or other weird fields.

During this process, I discovered the following things, but didn't act on them to keep this PR simple. They should probably be fixed in one or multiple separate PRs. **Edit:** See #223434

- `coenraads.bracket-pair-colorizer` no longer exists and should be removed
- `coenraads.bracket-pair-colorizer2` is deprecated and could be removed
- `faustinoaq.lex-flex-yacc-bison` no longer exists and should be removed
- `msjsdiag.debugger-for-chrome` is deprecated and could be removed
- `silvenon.mdx` is deprecated and could be removed or replaced by the official extension
- `jpoissonnier.vscode-styled-components` no longer exists (moved to `styled-components.vscode-styled-components`?) and should be removed or replaced
- The file should be reformatted by `nixpkgs-fmt`
- `matklad.rust-analyzer` should be moved to the `aliases` section
- The `github.*` packages are all defined inside one `{}` table expression, unlike other cases where one author has multiple extensions

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223308
base-commit: 6f558d3009c20cd2decc5b36057f78a033a6ff11
