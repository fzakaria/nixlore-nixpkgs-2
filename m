From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] NixOS auto upgrade: add openssh to path
Date: Fri, 19 Nov 2021 13:06:56 +0000
Message-ID: <146626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146626
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When a NixOS instance has specified remote builders and disabled local building, the auto upgrade job will fail with something like:
```
Nov 19 04:40:39 nixos nixos-upgrade-start[113583]: copying path '/nix/store/n3mrcjmafrg1p4xp764ravsanzivp1rx-glibc-locales-2.33-56' from 'https://cache.nixos.org'...
Nov 19 04:40:39 nixos nixos-upgrade-start[113583]: cannot build on 'ssh://terrorjack@makima.terrorjack.com': error: cannot connect to 'terrorjack@makima.terrorjack.com': error: unable to execute 'ssh': No such file or dir>
Nov 19 04:40:39 nixos nixos-upgrade-start[113583]: Failed to find a machine for remote build!
```
So `ssh` needs to be added to the path of auto upgrade job.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146626
base-commit: 7ffa2d86e2b27d9905fed58596c80aaf05bff49d
