From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-glm: add missing build dependency
Date: Thu, 22 Apr 2021 23:03:54 +0000
Message-ID: <120233.c825236506@nixpkgs.nixlore.dev>
In-Reply-To: <120233@nixpkgs.nixlore.dev>
References: <120233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120233#issuecomment-825236506
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea. Unfortunately, I just tried it and `dask-ml` is still failing with another error:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: dask_ml dask_ml.naive_bayes dask_ml.wrappers dask_ml.utils
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/7q3qsarzyffcm2sjb2yhjgy0d3hzdi7y-python3-3.8.8/lib/python3.8/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 975, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 671, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 783, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/pxysjj26dlnkk4yivwb8n2d51zmahnqm-python3.8-dask-ml-1.8.0/lib/python3.8/site-packages/dask_ml/__init__.py", line 4, in <module>
    from dask_ml.model_selection import _normalize
  File "/nix/store/pxysjj26dlnkk4yivwb8n2d51zmahnqm-python3.8-dask-ml-1.8.0/lib/python3.8/site-packages/dask_ml/model_selection/__init__.py", line 6, in <module>
    from ._hyperband import HyperbandSearchCV
  File "/nix/store/pxysjj26dlnkk4yivwb8n2d51zmahnqm-python3.8-dask-ml-1.8.0/lib/python3.8/site-packages/dask_ml/model_selection/_hyperband.py", line 12, in <module>
    from ._incremental import BaseIncrementalSearchCV
  File "/nix/store/pxysjj26dlnkk4yivwb8n2d51zmahnqm-python3.8-dask-ml-1.8.0/lib/python3.8/site-packages/dask_ml/model_selection/_incremental.py", line 15, in <module>
    import dask.dataframe as dd
  File "/nix/store/nv60iri29bia4szhhcvsdxgsci4wxvp6-python3.8-dask-2021.03.0/lib/python3.8/site-packages/dask/dataframe/__init__.py", line 13, in <module>
    from .io import (
  File "/nix/store/nv60iri29bia4szhhcvsdxgsci4wxvp6-python3.8-dask-2021.03.0/lib/python3.8/site-packages/dask/dataframe/io/__init__.py", line 13, in <module>
    from .csv import read_csv, to_csv, read_table, read_fwf
  File "/nix/store/nv60iri29bia4szhhcvsdxgsci4wxvp6-python3.8-dask-2021.03.0/lib/python3.8/site-packages/dask/dataframe/io/csv.py", line 392, in <module>
    AUTO_BLOCKSIZE = auto_blocksize(TOTAL_MEM, CPU_COUNT)
  File "/nix/store/nv60iri29bia4szhhcvsdxgsci4wxvp6-python3.8-dask-2021.03.0/lib/python3.8/site-packages/dask/dataframe/io/csv.py", line 382, in auto_blocksize
    blocksize = int(total_memory // cpu_count / memory_factor)
TypeError: unsupported operand type(s) for //: 'int' and 'NoneType'
```
