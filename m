From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tsm-client: use `libxcrypt-legacy`, drop `openssl_1_1`, use `concatLines` in module
Date: Wed, 05 Apr 2023 19:17:29 +0000
Message-ID: <224859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224859
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The main purpose of the pull request at hand is to fix `tsm-client`: We have to switch from `libxcrypt` to `libxcrypt-legacy` as `tsm-client` still needs `libcrypt.so.1`.

The pull request also fixes a mistake I did long ago which lead to the inclusion of `openssl` 1.1 as dependency.  Reverting that mistake also facilitates the efforts of https://github.com/NixOS/nixpkgs/issues/210452 .

Finally, I'm using the opportunity to replace occurences of `lib.concatStringsSep "\n"` by the new `lib.concatLines` in the `tsm-client` NixOS module.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

More:

- Both tests derivations (cli and gui) build/pass.
- Also successfully tested with a real tsm-server (uploaded some files for backup without errors/problems).  The connection is encrypted, which indicates that `tsm-client` again successfully uses its own `lib{crypto,ssl}.so` implementation.
- To ensure the new `lib.concatLines` doesn't introduce errors in the generated config file, I declared two server entries and compared the generated config files before and after the change.  The results match, up to insignificant empty lines.

###### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  2 packages built:

- tsm-client
- tsm-client-withGui

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224859
base-commit: 6ed024336b9f28e05dda6b2102effad0d717a30c
