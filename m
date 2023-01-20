From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Update mariadb-connector-c libraries
Date: Fri, 20 Jan 2023 13:24:23 +0000
Message-ID: <211772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211772
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Updated:
- mariadb-connector-c to 3.1.21;
- mariadb-connector-c to 3.2.7;
- init mariadb-connector-c to 3.3.5;

Fixed locate libdir and plugindir.
Befoare PR:
```
Copyright 2011-2020 MariaDB Corporation AB
Get compiler flags for using the MariaDB Connector/C.
Usage: mariadb_config [OPTIONS]
Compiler: GNU 11.3.0
  --cflags        [-I/nix/store/fm0qlsp6agbmvslcr3h4x50035xnd9rs-mariadb-connector-c-3.3.3-dev/include -I/nix/store/fm0qlsp6agbmvslcr3h4x50035xnd9rs-mariadb-connector-c-3.3.3-dev/include/mysql]
  --include       [-I/nix/store/fm0qlsp6agbmvslcr3h4x50035xnd9rs-mariadb-connector-c-3.3.3-dev/include -I/nix/store/fm0qlsp6agbmvslcr3h4x50035xnd9rs-mariadb-connector-c-3.3.3-dev/include/mysql]
  --libs          [-L/nix/store/2dqphviaiyjjlkg3mkdrzrqh2ihx735c-mariadb-connector-c-3.3.3/lib/mariadb/ -lmariadb]
  --libs_r        [-L/nix/store/2dqphviaiyjjlkg3mkdrzrqh2ihx735c-mariadb-connector-c-3.3.3/lib/mariadb/ -lmariadb]
  --libs_sys      [-ldl -lm -lssl -lcrypto]
  --version       [10.8.4]
  --cc_version    [3.3.3]
  --socket        [/run/mysqld/mysqld.sock]
  --port          [3306]
  --plugindir     [/nix/store/fm0qlsp6agbmvslcr3h4x50035xnd9rs-mariadb-connector-c-3.3.3-dev/lib/mariadb/plugin]
  --tlsinfo       [OpenSSL 3.0.7]
  --variable=VAR  VAR is one of:
      pkgincludedir  [/nix/store/fm0qlsp6agbmvslcr3h4x50035xnd9rs-mariadb-connector-c-3.3.3-dev/include/mariadb]
      pkglibdir      [/nix/store/fm0qlsp6agbmvslcr3h4x50035xnd9rs-mariadb-connector-c-3.3.3-dev/lib/mariadb]
      pkgplugindir   [/nix/store/fm0qlsp6agbmvslcr3h4x50035xnd9rs-mariadb-connector-c-3.3.3-dev/lib/mariadb/plugin]

```
After PR:
```
Copyright 2011-2020 MariaDB Corporation AB
Get compiler flags for using the MariaDB Connector/C.
Usage: mariadb_config [OPTIONS]
Compiler: GNU 11.3.0
  --cflags        [-I/nix/store/acq8wvlg3l41k61wchkdq28md39h08hw-mariadb-connector-c-3.3.3-dev/include -I/nix/store/acq8wvlg3l41k61wchkdq28md39h08hw-mariadb-connector-c-3.3.3-dev/include/mysql]
  --include       [-I/nix/store/acq8wvlg3l41k61wchkdq28md39h08hw-mariadb-connector-c-3.3.3-dev/include -I/nix/store/acq8wvlg3l41k61wchkdq28md39h08hw-mariadb-connector-c-3.3.3-dev/include/mysql]
  --libs          [-L/nix/store/dz8lazan3afc8cbb9dhhmcdczym0ap69-mariadb-connector-c-3.3.3/lib/mariadb -lmariadb]
  --libs_r        [-L/nix/store/dz8lazan3afc8cbb9dhhmcdczym0ap69-mariadb-connector-c-3.3.3/lib/mariadb -lmariadb]
  --libs_sys      [-ldl -lm -lssl -lcrypto]
  --version       [10.8.4]
  --cc_version    [3.3.3]
  --socket        [/run/mysqld/mysqld.sock]
  --port          [3306]
  --plugindir     [/nix/store/dz8lazan3afc8cbb9dhhmcdczym0ap69-mariadb-connector-c-3.3.3/lib/mariadb/plugin]
  --tlsinfo       [OpenSSL 3.0.7]
  --variable=VAR  VAR is one of:
      pkgincludedir  [/nix/store/acq8wvlg3l41k61wchkdq28md39h08hw-mariadb-connector-c-3.3.3-dev/include/mariadb]
      pkglibdir      [/nix/store/dz8lazan3afc8cbb9dhhmcdczym0ap69-mariadb-connector-c-3.3.3/lib/mariadb]
      pkgplugindir   [/nix/store/dz8lazan3afc8cbb9dhhmcdczym0ap69-mariadb-connector-c-3.3.3/lib/mariadb/plugin]

```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211772
base-commit: c1460d70aa01ff4fd595b3efb195ca5975a13de0
