From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [DRAFT] python310Packages.conda: 4.3.16 -> 4.14.0
Date: Mon, 08 Aug 2022 16:07:05 +0000
Message-ID: <185678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185678
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently conda tests fail with https://github.com/conda/conda/issues/7931
```
[...]
  File "/nix/store/xz8645jq7fkz3d7hrxd80854iscj6d8a-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/assertion/rewrite.py", line 168, in exec_module
    exec(co, module.__dict__)
  File "/build/source/conda/testing/fixtures.py", line 8, in <module>
    from conda.gateways.disk.create import TemporaryDirectory
  File "/build/source/conda/gateways/disk/create.py", line 18, in <module>
    from .delete import path_is_clean, rm_rf
  File "/build/source/conda/gateways/disk/delete.py", line 16, in <module>
    from .link import islink, lexists
  File "/build/source/conda/gateways/disk/link.py", line 15, in <module>
    from ...exceptions import CondaOSError, ParseError
  File "/build/source/conda/exceptions.py", line 19, in <module>
    from .models.channel import Channel
  File "/build/source/conda/models/channel.py", line 13, in <module>
    from ..base.context import context, Context
  File "/build/source/conda/base/context.py", line 51, in <module>
    from ..common.configuration import (Configuration, ConfigurationLoadError, MapParameter,
  File "/build/source/conda/common/configuration.py", line 33, in <module>
    from .serialize import yaml_round_trip_load
  File "/build/source/conda/common/serialize.py", line 45, in <module>
    yaml.representer.RoundTripRepresenter.add_representer(odict, represent_ordereddict)
AttributeError: module 'ruamel_yaml' has no attribute 'representer'. Did you mean: 'Representer'?
```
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185678
base-commit: 6efa5c77edd931f53f4f68768ec54bbe596c8492
