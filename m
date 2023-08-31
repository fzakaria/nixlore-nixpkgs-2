From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.qudida (with config.cudaSupport)
Date: Thu, 31 Aug 2023 18:13:47 +0000
Message-ID: <252616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252616
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python310Packages.qudida with `config.cudaSupport` set

### Build log
```
 ...
Check whether the following modules can be imported: qudida
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/l0fxhv0ya9xmxcnirha1ghds931idcf9-python3.10-qudida-0.0.4/lib/python3.10/site-packages/qudida/__init__.py", line 6, in <module>
    from sklearn.decomposition import PCA
  File "/nix/store/ibgcrhzidwqi9fzvkwvd2nlaxcvv98i3-python3.10-scikit-learn-1.3.0/lib/python3.10/site-packages/sklearn/__init__.py", line 83, in <module>
    from .base import clone
  File "/nix/store/ibgcrhzidwqi9fzvkwvd2nlaxcvv98i3-python3.10-scikit-learn-1.3.0/lib/python3.10/site-packages/sklearn/base.py", line 19, in <module>
    from .utils import _IS_32BIT
  File "/nix/store/ibgcrhzidwqi9fzvkwvd2nlaxcvv98i3-python3.10-scikit-learn-1.3.0/lib/python3.10/site-packages/sklearn/utils/__init__.py", line 22, in <module>
    from ._param_validation import Interval, validate_params
  File "/nix/store/ibgcrhzidwqi9fzvkwvd2nlaxcvv98i3-python3.10-scikit-learn-1.3.0/lib/python3.10/site-packages/sklearn/utils/_param_validation.py", line 15, in <module>
    from .validation import _is_arraylike_not_scalar
  File "/nix/store/ibgcrhzidwqi9fzvkwvd2nlaxcvv98i3-python3.10-scikit-learn-1.3.0/lib/python3.10/site-packages/sklearn/utils/validation.py", line 28, in <module>
    from ..utils._array_api import _asarray_with_order, _is_numpy_namespace, get_namespace
  File "/nix/store/ibgcrhzidwqi9fzvkwvd2nlaxcvv98i3-python3.10-scikit-learn-1.3.0/lib/python3.10/site-packages/sklearn/utils/_array_api.py", line 9, in <module>
    from .fixes import parse_version
  File "/nix/store/ibgcrhzidwqi9fzvkwvd2nlaxcvv98i3-python3.10-scikit-learn-1.3.0/lib/python3.10/site-packages/sklearn/utils/fixes.py", line 18, in <module>
    import scipy.stats
  File "/nix/store/ia5s1y8q4qmhr20d148mx4x4znm145qr-python3.10-scipy-1.11.2/lib/python3.10/site-packages/scipy/stats/__init__.py", line 608, in <module>
    from ._stats_py import *
  File "/nix/store/ia5s1y8q4qmhr20d148mx4x4znm145qr-python3.10-scipy-1.11.2/lib/python3.10/site-packages/scipy/stats/_stats_py.py", line 46, in <module>
    from . import distributions
  File "/nix/store/ia5s1y8q4qmhr20d148mx4x4znm145qr-python3.10-scipy-1.11.2/lib/python3.10/site-packages/scipy/stats/distributions.py", line 8, in <module>
    from ._distn_infrastructure import (rv_discrete, rv_continuous, rv_frozen)  # noqa: F401
  File "/nix/store/ia5s1y8q4qmhr20d148mx4x4znm145qr-python3.10-scipy-1.11.2/lib/python3.10/site-packages/scipy/stats/_distn_infrastructure.py", line 23, in <module>
    from scipy import optimize
  File "/nix/store/ia5s1y8q4qmhr20d148mx4x4znm145qr-python3.10-scipy-1.11.2/lib/python3.10/site-packages/scipy/__init__.py", line 189, in __getattr__
    return _importlib.import_module(f'scipy.{name}')
  File "/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/ia5s1y8q4qmhr20d148mx4x4znm145qr-python3.10-scipy-1.11.2/lib/python3.10/site-packages/scipy/optimize/__init__.py", line 422, in <module>
    from ._linprog import linprog, linprog_verbose_callback
  File "/nix/store/ia5s1y8q4qmhr20d148mx4x4znm145qr-python3.10-scipy-1.11.2/lib/python3.10/site-packages/scipy/optimize/_linprog.py", line 21, in <module>
    from ._linprog_highs import _linprog_highs
  File "/nix/store/ia5s1y8q4qmhr20d148mx4x4znm145qr-python3.10-scipy-1.11.2/lib/python3.10/site-packages/scipy/optimize/_linprog_highs.py", line 20, in <module>
    from ._highs._highs_wrapper import _highs_wrapper
ImportError: /nix/store/dv3xazvqswyfqi0g6j9lmx7pb763gj0b-gcc-11.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/ia5s1y8q4qmhr20d148mx
lines 111-158/158 (END)
```
### Additional context

Seems related to and #220341 and #226165.

### Notify maintainers

@ConnorBaker @SomeoneSerge for CUDA

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux ..., nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252616
