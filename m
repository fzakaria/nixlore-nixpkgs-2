From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/mysql: harden default configuration
Date: Wed, 16 Feb 2022 10:36:28 +0000
Message-ID: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make several changes to increase MySQL default security:

* Bind to localhost, not to all interfaces. This brings it closer to PostgreSQL, where default is also to bind to localhost. Someone also mentioned to me that CentOS configures MySQL that way, though I didn't find any immediate confirmation to that;
* Remove anonymous users and default `test` database. This is what [`mysql_secure_installation`](https://dev.mysql.com/doc/refman/8.0/en/mysql-secure-installation.html) does. We only perform this on initial database setup, so this doesn't affect existing databases.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Tested by building and running a machine and checking that MySQL now binds to 127.0.0.1 and ::1, `test` database doesn't exist and I can't connect to database as any user except `mysql` and `root`.

I would also like to run tests, but for some reason e.g. `tests.mysql.mariadb_106.x86_64-linux` doesn't exist, and `tests.mysql.mariadb_106` tries to run a test for aarch64, which leads to "Exec format error". MySQL tests also [fail on Hydra](https://hydra.nixos.org/eval/1743296?filter=tests.mysql&compare=1743278&full=).

I placed a release notes entry on top of current release notes, because it can potentially affect production deployments. I also considered making interface binding change dependent on `system.stateVersion`, but decided against it because this is not a state change, but a configuration change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160310
base-commit: b37bf4cdf6e0f240ac19cfbd22388b9627f2f855
