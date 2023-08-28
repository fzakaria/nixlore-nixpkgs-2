From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pgadmin4: 7.5 -> 7.6
Date: Mon, 28 Aug 2023 09:43:32 +0000
Message-ID: <251936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251936
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

[Release notes](https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_7_6.html)

Due to this commit https://github.com/pgadmin-org/pgadmin4/commit/34f160cec77ec416a914506d0f87ee5cefcbef9f, pgadmin4 module now fails to start with a circular import:
```
pgadmin-pre-start[835]: Traceback (most recent call last):
pgadmin-pre-start[835]:   File "/nix/store/l9swdlqfywcbi03yp0drxadxpbrk2jqv-pgadmin-7.6/bin/.pgadmin4-setup-wrapped", line 6, in <module>
pgadmin-pre-start[835]:     from pgadmin4.setup import main
pgadmin-pre-start[835]:   File "/nix/store/l9swdlqfywcbi03yp0drxadxpbrk2jqv-pgadmin-7.6/lib/python3.10/site-packages/pgadmin4/setup.py", line 31, in <module>
pgadmin-pre-start[835]:     from pgadmin.model import db, Version, SCHEMA_VERSION as CURRENT_SCHEMA_VERSION
pgadmin-pre-start[835]:   File "/nix/store/l9swdlqfywcbi03yp0drxadxpbrk2jqv-pgadmin-7.6/lib/python3.10/site-packages/pgadmin4/pgadmin/__init__.py", line 39, in <module>
pgadmin-pre-start[835]:     from pgadmin.model import db, Role, Server, SharedServer, ServerGroup, 
pgadmin-pre-start[835]:   File "/nix/store/l9swdlqfywcbi03yp0drxadxpbrk2jqv-pgadmin-7.6/lib/python3.10/site-packages/pgadmin4/pgadmin/model/__init__.py", line 26, in <module>
pgadmin-pre-start[835]:     import config
pgadmin-pre-start[835]:   File "/nix/store/l9swdlqfywcbi03yp0drxadxpbrk2jqv-pgadmin-7.6/lib/python3.10/site-packages/pgadmin4/config.py", line 32, in <module>
pgadmin-pre-start[835]:     from pgadmin.utils import env, IS_WIN, fs_short_path
pgadmin-pre-start[835]:   File "/nix/store/l9swdlqfywcbi03yp0drxadxpbrk2jqv-pgadmin-7.6/lib/python3.10/site-packages/pgadmin4/pgadmin/utils/__init__.py", line 23, in <module>
pgadmin-pre-start[835]:     from .paths import get_storage_directory
pgadmin-pre-start[835]:   File "/nix/store/l9swdlqfywcbi03yp0drxadxpbrk2jqv-pgadmin-7.6/lib/python3.10/site-packages/pgadmin4/pgadmin/utils/paths.py", line 18, in <module>
pgadmin-pre-start[835]:     from pgadmin.model import User
pgadmin-pre-start[835]: ImportError: cannot import name 'User' from partially initialized module 'pgadmin.model' (most likely due to a circular import) (/nix/store/l9swdlqfywcbi03yp0drxadxpbrk2jqv-pgadmin-7.6/lib/python3.10/site-packages/pgadmin4/pgadmin/model/__init__.py)
systemd[1]: pgadmin.service: Control process exited, code=exited, status=1/FAILURE
```
We change upstreams code to better work with our systemd service and expose the `main` function (in #161521). This somehow caused the above error to happen.

I have tinkered with it quite a bit, but I haven't found a solution to not have a circular import without having to re-write upstreams layout. IMHO `config.py` should only serve constants and not also import functions. Especially when those functions (as in this case `model`) tries to import its upstream module.

In any case, I altered umpstreams changes to pass the default values to `pool_size` and `max_overflow`.
The cause of the upstream change is outlined here (https://github.com/pgadmin-org/pgadmin4/issues/6208). If you face the same problems, please comment here.

I am open to suggestions to add a different workaround. If no other viable solution can be found, I don't think using the defaults will cause much trouble either.

## Things done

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251936
base-commit: 089313d7c7c864b21648d78fb8700062dafab1f2
