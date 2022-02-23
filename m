From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyamg fails to build
Date: Wed, 23 Feb 2022 01:56:13 +0000
Message-ID: <161442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161442
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

python3Packages.pyamg fails to build since https://github.com/NixOS/nixpkgs/commit/a40f6d4b615d01f384db32392da64d237f6cb3be.

The log produced is
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/hlnvqz5qgvis741gb49djc61hwcgxiad-pyamg-4.2.1.tar.gz
source root is pyamg-4.2.1
setting SOURCE_DATE_EPOCH to timestamp 1640131400 of file pyamg-4.2.1/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 33, in __getattr__
    return next(
StopIteration

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 387, in _parse_attr
    return getattr(StaticModule(module_name), attr_name)
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 41, in __getattr__
    raise AttributeError(
AttributeError: pyamg has no attribute __version__

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/pyamg-4.2.1/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 43, in <module>
    setup(
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/__init__.py", line 153, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/distutils/core.py", line 121, in setup
    dist.parse_config_files()
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/dist.py", line 778, in parse_config_files
    parse_configuration(self, self.command_options,
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 157, in parse_configuration
    meta.parse()
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 463, in parse
    section_parser_method(section_options)
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 436, in parse_section
    self[name] = value
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 220, in __setitem__
    value = parser(value)
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 557, in _parse_version
    version = self._parse_attr(value, self.package_dir)
  File "/nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/config.py", line 390, in _parse_attr
    module = importlib.import_module(module_name)
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
  File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 850, in exec_module
  File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
  File "/build/pyamg-4.2.1/pyamg/__init__.py", line 11, in <module>
    from . import (aggregation, amg_core, classical, gallery, krylov, relaxation, util, vis)
  File "/build/pyamg-4.2.1/pyamg/aggregation/__init__.py", line 3, in <module>
    from .adaptive import adaptive_sa_solver
  File "/build/pyamg-4.2.1/pyamg/aggregation/adaptive.py", line 9, in <module>
    from ..multilevel import MultilevelSolver
  File "/build/pyamg-4.2.1/pyamg/multilevel.py", line 13, in <module>
    from . import krylov
  File "/build/pyamg-4.2.1/pyamg/krylov/__init__.py", line 3, in <module>
    from ._gmres import gmres
  File "/build/pyamg-4.2.1/pyamg/krylov/_gmres.py", line 4, in <module>
    from ._gmres_householder import gmres_householder
  File "/build/pyamg-4.2.1/pyamg/krylov/_gmres_householder.py", line 10, in <module>
    from pyamg import amg_core
  File "/build/pyamg-4.2.1/pyamg/amg_core/__init__.py", line 4, in <module>
    from .evolution_strength import (apply_absolute_distance_filter, apply_distance_filter,
ModuleNotFoundError: No module named 'pyamg.amg_core.evolution_strength'


```
### Expected behavior
Build succeeds

### Additional context
Add any other context about the problem here.

### Notify maintainers
@costrouc

### Metadata
```console
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.101, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `""`
 - channels(joshua): `""`
 - nixpkgs: `/nix/store/2rx3ff4zin1b13gjgg5n5rhhxm3hq3d3-24abz5xd3rlaqd4gxlk9bw8fqi9mdv1h-nixpkgs-patched-d5f2378`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161442
