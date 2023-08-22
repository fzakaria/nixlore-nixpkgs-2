From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.minichain: init at 0.3.3
Date: Tue, 22 Aug 2023 04:28:04 +0000
Message-ID: <248195.c1687398702@nixpkgs.nixlore.dev>
In-Reply-To: <248195@nixpkgs.nixlore.dev>
References: <248195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248195#issuecomment-1687398702
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to support python3.11.
Can we `disabled = pythonAtLeast "3.11"`?
Besides this, LGTM.
```
Check whether the following modules can be imported: minichain
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/h29rxipmgnk10p9hx92ndkmfrh26p9b5-python3-3.11.4/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/jjc5nvqzxbfsharffs2g0mlwp4fs591y-python3.11-minichain-0.3.3/lib/python3.11/site-packages/minichain/__init__.py", line 1, in <module>
    from .backend import (
  File "/nix/store/jjc5nvqzxbfsharffs2g0mlwp4fs591y-python3.11-minichain-0.3.3/lib/python3.11/site-packages/minichain/backend.py", line 309, in <module>
    @dataclass
     ^^^^^^^^^
  File "/nix/store/h29rxipmgnk10p9hx92ndkmfrh26p9b5-python3-3.11.4/lib/python3.11/dataclasses.py", line 1230, in dataclass
    return wrap(cls)
           ^^^^^^^^^
  File "/nix/store/h29rxipmgnk10p9hx92ndkmfrh26p9b5-python3-3.11.4/lib/python3.11/dataclasses.py", line 1220, in wrap
    return _process_class(cls, init, repr, eq, order, unsafe_hash,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h29rxipmgnk10p9hx92ndkmfrh26p9b5-python3-3.11.4/lib/python3.11/dataclasses.py", line 958, in _process_class
    cls_fields.append(_get_field(cls, name, type, kw_only))
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h29rxipmgnk10p9hx92ndkmfrh26p9b5-python3-3.11.4/lib/python3.11/dataclasses.py", line 815, in _get_field
    raise ValueError(f'mutable default {type(f.default)} for field '
ValueError: mutable default <class 'minichain.backend.RunLog'> for field run_log is not allowed: use default_factory
```
