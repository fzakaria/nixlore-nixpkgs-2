From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.qudida (with config.cudaSupport)
Date: Thu, 31 Aug 2023 18:24:10 +0000
Message-ID: <252616.c1701552038@nixpkgs.nixlore.dev>
In-Reply-To: <252616@nixpkgs.nixlore.dev>
References: <252616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252616#issuecomment-1701552038
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is triggering the (I believe known) issue of opencv4 and scikitlearn being import order dependent.
```
nix-shell -p 'python310.withPackages (ps: [ ps.scikitlearn ps.opencv4 ])'
python3
>>> import cv2
>>> from sklearn.decomposition import PCA
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/sklearn/__init__.py", line 82, in <module>
    from .base import clone
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/sklearn/base.py", line 17, in <module>
    from .utils import _IS_32BIT
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/sklearn/utils/__init__.py", line 25, in <module>
    from .fixes import parse_version, threadpool_info
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/sklearn/utils/fixes.py", line 19, in <module>
    import scipy.stats
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/stats/__init__.py", line 485, in <module>
    from ._stats_py import *
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/stats/_stats_py.py", line 46, in <module>
    from . import distributions
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/stats/distributions.py", line 8, in <module>
    from ._distn_infrastructure import (rv_discrete, rv_continuous, rv_frozen)
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/stats/_distn_infrastructure.py", line 22, in <module>
    from scipy import optimize
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/__init__.py", line 200, in __getattr__
    return _importlib.import_module(f'scipy.{name}')
  File "/nix/store/1r6n7v2wam7gkr18gxccpg7p5ywgw551-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/optimize/__init__.py", line 417, in <module>
    from ._linprog import linprog, linprog_verbose_callback
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/optimize/_linprog.py", line 21, in <module>
    from ._linprog_highs import _linprog_highs
  File "/nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/optimize/_linprog_highs.py", line 20, in <module>
    from ._highs._highs_wrapper import _highs_wrapper
ImportError: /nix/store/krly2fwy035wssbjslp476p142zi0df2-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/z5wy1rmp8400ba5yrj178lxhbnbar8nv-python3-3.10.11-env/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so)
```
where importing in the opposite order works fine
```
nix-shell -p 'python310.withPackages (ps: [ ps.scikitlearn ps.opencv4 ])'
python3
>>> from sklearn.decomposition import PCA
>>> import cv2
>>>
```
qudida (and albumentations) have imports in the breaking order

https://github.com/arsenyinfo/qudida/blob/main/qudida/__init__.py#L4-L6
https://github.com/albumentations-team/albumentations/blob/e3b47b3a127f92541cfeb16abbb44a6f8bf79cc8/albumentations/augmentations/domain_adaptation.py#L4-L8
