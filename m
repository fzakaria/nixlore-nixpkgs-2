From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [21.11] python39: 3.9.6 -> 3.9.11; python310: 3.10.0 -> 3.10.3
Date: Wed, 30 Mar 2022 04:57:47 +0000
Message-ID: <164656.c1082621998@nixpkgs.nixlore.dev>
In-Reply-To: <164656@nixpkgs.nixlore.dev>
References: <164656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164656#issuecomment-1082621998
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requests-cache fails on import
```python
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: requests_cache
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/n35ldca6pxnil9khwlpnvr31k2n6p2dg-python3-3.9.11/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
  File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 850, in exec_module
  File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
  File "/nix/store/gqaxbhgb74lwxdxid9imwijvngac2g29-python3.9-requests-cache-0.8.1/lib/python3.9/site-packages/requests_cache/__init__.py", line 43, in <module>
    from .backends import *
  File "/nix/store/gqaxbhgb74lwxdxid9imwijvngac2g29-python3.9-requests-cache-0.8.1/lib/python3.9/site-packages/requests_cache/backends/__init__.py", line 8, in <module>
    from .base import BaseCache, BaseStorage
  File "/nix/store/gqaxbhgb74lwxdxid9imwijvngac2g29-python3.9-requests-cache-0.8.1/lib/python3.9/site-packages/requests_cache/backends/base.py", line 18, in <module>
    from ..serializers import init_serializer
  File "/nix/store/gqaxbhgb74lwxdxid9imwijvngac2g29-python3.9-requests-cache-0.8.1/lib/python3.9/site-packages/requests_cache/serializers/__init__.py", line 6, in <module>
    from .preconf import (
  File "/nix/store/gqaxbhgb74lwxdxid9imwijvngac2g29-python3.9-requests-cache-0.8.1/lib/python3.9/site-packages/requests_cache/serializers/preconf.py", line 26, in <module>
    base_stage = CattrStage()  #: Base stage for all serializer pipelines
  File "/nix/store/gqaxbhgb74lwxdxid9imwijvngac2g29-python3.9-requests-cache-0.8.1/lib/python3.9/site-packages/requests_cache/serializers/cattrs.py", line 32, in __init__
    self.converter = init_converter(factory)
  File "/nix/store/gqaxbhgb74lwxdxid9imwijvngac2g29-python3.9-requests-cache-0.8.1/lib/python3.9/site-packages/requests_cache/serializers/cattrs.py", line 67, in init_converter
    converter.register_structure_hook(
  File "/nix/store/vrv8sin3381s23p086ywl8n8jfyiz4q2-python3.9-cattrs-1.8.0/lib/python3.9/site-packages/cattr/converters.py", line 263, in register_structure_hook
    self._structure_func.register_cls_list([(cl, func)])
  File "/nix/store/vrv8sin3381s23p086ywl8n8jfyiz4q2-python3.9-cattrs-1.8.0/lib/python3.9/site-packages/cattr/dispatch.py", line 57, in register_cls_list
    self._single_dispatch.register(cls, handler)
  File "/nix/store/n35ldca6pxnil9khwlpnvr31k2n6p2dg-python3-3.9.11/lib/python3.9/functools.py", line 855, in register
    raise TypeError(
TypeError: Invalid first argument to `register()`. ForwardRef('CachedResponse') is not a class.
```
