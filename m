From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update browserpass from 3.0.6 to 3.0.10
Date: Sun, 24 Apr 2022 20:24:32 +0000
Message-ID: <170128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170128
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Here is the changelog: https://github.com/browserpass/browserpass-native/releases/tag/3.0.10

This package was at version 3.0.6 which was released in April 2019. A new version has been published today.

###### Things done

The patch that was applied in `postPatch` for the Makefile did not work anymore because the variables changed to be assigned using simply `=` instead of `:=`. I updated this accordingly.

I also added `CGO_ENABLED = 0;` to build the package without cgo. The maintainer explains that since version 3.0.9, they build `browserpass` without cgo for all other package managers. So it could be more consistent to have nix also build it without cgo.

https://github.com/browserpass/browserpass-native/pull/119#issuecomment-1107851161

I tested the resulted binary on my machine, and the connection with the browserpass chromium extension works correctly.

ping @rvolosatovs @infinisil 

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170128
base-commit: e76c8952c938d4b49e70e5e24f6d7568749c7b5d
