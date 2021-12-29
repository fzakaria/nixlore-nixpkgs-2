From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.{django-redis,redis,hiredis,packaging,lz4}: update and refactor
Date: Wed, 29 Dec 2021 02:34:13 +0000
Message-ID: <152550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152550
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
django-redis
- https://github.com/jazzband/django-redis/releases/tag/5.2.0

packaging
- https://github.com/pypa/packaging/releases/tag/21.3
- https://github.com/pypa/packaging/releases/tag/21.2
- https://github.com/pypa/packaging/releases/tag/21.1
- https://github.com/pypa/packaging/releases/tag/21.0

hiredis
- does not depend on redis anymore, but redis optionally depends on hiredis, removing redis dependency solves infinite recursion

redis
- https://github.com/redis/redis-py/releases/tag/v4.1.0
- https://github.com/redis/redis-py/releases/tag/v4.0.2
- https://github.com/redis/redis-py/releases/tag/v4.0.1
- https://github.com/redis/redis-py/releases/tag/v4.0.0

lz4
- https://github.com/python-lz4/python-lz4/releases/tag/v3.1.12
- https://github.com/python-lz4/python-lz4/releases/tag/v3.1.11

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152550
base-commit: 36839cd87b76e8aa9f29dda4a54aa2d6e51bcdaf
