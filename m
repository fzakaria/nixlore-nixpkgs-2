From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Sat, 14 Jan 2023 15:55:49 +0000
Message-ID: <210297.c1382828462@nixpkgs.nixlore.dev>
In-Reply-To: <210297@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#issuecomment-1382828462
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting `pythonNamespaces` to get rid of `__init__py`s that would prevent PEP420 compat, but nested module lookups into `chip.clusters` would still fail for one of the packages.
```
# core
lib/python3.10/site-packages/chip/clusters/
lib/python3.10/site-packages/chip/clusters/Attribute.py
lib/python3.10/site-packages/chip/clusters/Command.py
lib/python3.10/site-packages/chip/clusters/__pycache__/
lib/python3.10/site-packages/chip/clusters/__pycache__/Attribute.cpython-310.pyc
lib/python3.10/site-packages/chip/clusters/__pycache__/Command.cpython-310.pyc

# clusters
lib/python3.10/site-packages/chip/clusters/
lib/python3.10/site-packages/chip/clusters/CHIPClusters.py
lib/python3.10/site-packages/chip/clusters/ClusterObjects.py
lib/python3.10/site-packages/chip/clusters/Objects.py
lib/python3.10/site-packages/chip/clusters/TestObjects.py
lib/python3.10/site-packages/chip/clusters/Types.py
lib/python3.10/site-packages/chip/clusters/__pycache__/
lib/python3.10/site-packages/chip/clusters/__pycache__/CHIPClusters.cpython-310.pyc
lib/python3.10/site-packages/chip/clusters/__pycache__/ClusterObjects.cpython-310.pyc
lib/python3.10/site-packages/chip/clusters/__pycache__/Objects.cpython-310.pyc
lib/python3.10/site-packages/chip/clusters/__pycache__/TestObjects.cpython-310.pyc
lib/python3.10/site-packages/chip/clusters/__pycache__/Types.cpython-310.pyc
```
```pytb
_________________ ERROR collecting tests/server/test_server.py _________________
ImportError while importing test module '/build/source/tests/server/test_server.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/server/test_server.py:8: in <module>
    from chip.clusters import ClusterCommand
E   ImportError: cannot import name 'ClusterCommand' from 'chip.clusters' (unknown location)
=========================== short test summary info ============================
ERROR tests/server/test_server.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.18s ===============================
```
That's because the `__init__.py` below `chip.clusters` isn't boilerplate, but includes the required imports.
```python
"""Provides Python APIs for CHIP."""
from . import Command
from . import Attribute
from .Objects import *
from . import CHIPClusters
```
This means we can't remove it and as such can't achieve PEP420 compatible namespacing between the two packages.

This warrants an upstream issue, but should not block the inclusion of matter support in our home-assistant as it is.
