From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [python3Packages.hydra-core] `import hydra.commpose` fails
Date: Tue, 03 Jan 2023 04:47:12 +0000
Message-ID: <208843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208843
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `import hydra.commpose` does not work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enter a nix-shell with hydra-core (I'm testing on a6b1de7902d7bc38480a5b86aaaf6b3a9d57efd1)
2. In python, run `import hydra.commpose`
3. observe failure
```
In [2]: import hydra.commpose
---------------------------------------------------------------------------
ModuleNotFoundError                       Traceback (most recent call last)
Input In [2], in <cell line: 1>()
----> 1 import hydra.commpose

File /nix/store/sph906fq61gp0r0qb96wdgml6l40b67q-python3.10-hydra-core-1.3.1/lib/python3.10/site-packages/hydra/__init__.py:5, in <module>
      1 # Copyright (c) Facebook, Inc. and its affiliates. All Rights Reserved
      2 
      3 # Source of truth for Hydra's version
      4 __version__ = "1.3.1"
----> 5 from hydra import utils
      6 from hydra.errors import MissingConfigException
      7 from hydra.main import main

File /nix/store/sph906fq61gp0r0qb96wdgml6l40b67q-python3.10-hydra-core-1.3.1/lib/python3.10/site-packages/hydra/utils.py:8, in <module>
      5 from pathlib import Path
      6 from typing import Any, Callable
----> 8 import hydra._internal.instantiate._instantiate2
      9 import hydra.types
     10 from hydra._internal.utils import _locate

File /nix/store/sph906fq61gp0r0qb96wdgml6l40b67q-python3.10-hydra-core-1.3.1/lib/python3.10/site-packages/hydra/_internal/instantiate/_instantiate2.py:12, in <module>
      9 from omegaconf import OmegaConf, SCMode
     10 from omegaconf._utils import is_structured_config
---> 12 from hydra._internal.utils import _locate
     13 from hydra.errors import InstantiationException
     14 from hydra.types import ConvertMode, TargetConf

File /nix/store/sph906fq61gp0r0qb96wdgml6l40b67q-python3.10-hydra-core-1.3.1/lib/python3.10/site-packages/hydra/_internal/utils.py:18, in <module>
     16 from hydra._internal.config_search_path_impl import ConfigSearchPathImpl
     17 from hydra.core.config_search_path import ConfigSearchPath, SearchPathQuery
---> 18 from hydra.core.utils import get_valid_filename, validate_config_path
     19 from hydra.errors import (
     20     CompactHydraException,
     21     InstantiationException,
     22     SearchPathException,
     23 )
     24 from hydra.types import RunMode, TaskFunction

File /nix/store/sph906fq61gp0r0qb96wdgml6l40b67q-python3.10-hydra-core-1.3.1/lib/python3.10/site-packages/hydra/core/utils.py:18, in <module>
     14 from typing import Any, Dict, Optional, Sequence, Union, cast
     16 from omegaconf import DictConfig, OmegaConf, open_dict, read_write
---> 18 from hydra import version
     19 from hydra._internal.deprecation_warning import deprecation_warning
     20 from hydra.core.hydra_config import HydraConfig

File /nix/store/sph906fq61gp0r0qb96wdgml6l40b67q-python3.10-hydra-core-1.3.1/lib/python3.10/site-packages/hydra/version.py:8, in <module>
      5 from textwrap import dedent
      6 from typing import Any, Optional
----> 8 from packaging.version import Version
     10 from . import __version__
     11 from ._internal.deprecation_warning import deprecation_warning

ModuleNotFoundError: No module named 'packaging'
```
### Expected behavior
The import to work.

### Screenshots
n/a

### Additional context
Uncovered while working on packaging https://github.com/facebookresearch/nocturne

### Notify maintainers

@bcdarwin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.1105.f91f4c0fb60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nix-ld, nixos-22.05-small"`
 - channels(skainswo): `"home-manager, nixpkgs-unstable-22.05pre343295.adf7f03d3bf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208843
