From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.2.1 -> 8.3.0
Date: Sat, 16 Sep 2023 23:05:12 +0000
Message-ID: <254963.c1722336315@nixpkgs.nixlore.dev>
In-Reply-To: <254963@nixpkgs.nixlore.dev>
References: <254963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254963#issuecomment-1722336315
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing `python3.pkgs.brotlicffi` fail on `python-updates`, which blocks `python3.pkgs.requests`.
```
brotlicffi-aarch64-darwin> pythonImportsCheckPhase
brotlicffi-aarch64-darwin> Executing pythonImportsCheckPhase
brotlicffi-aarch64-darwin> Check whether the following modules can be imported: brotlicffi
brotlicffi-aarch64-darwin> Traceback (most recent call last):
brotlicffi-aarch64-darwin>   File "<string>", line 1, in <module>
brotlicffi-aarch64-darwin>   File "<string>", line 1, in <lambda>
brotlicffi-aarch64-darwin>   File "/nix/store/hch43i8m9faf0xzl66rkqjvqd4kss2ag-python3-3.11.5/lib/python3.11/importlib/__init__.py", line 126, in import_module
brotlicffi-aarch64-darwin>     return _bootstrap._gcd_import(name[level:], package, level)
brotlicffi-aarch64-darwin>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
brotlicffi-aarch64-darwin>   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
brotlicffi-aarch64-darwin>   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
brotlicffi-aarch64-darwin>   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
brotlicffi-aarch64-darwin>   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
brotlicffi-aarch64-darwin>   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
brotlicffi-aarch64-darwin>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
brotlicffi-aarch64-darwin>   File "/nix/store/w3cynm10q7zrjg8pmf19d83mkkrvki93-python3.11-brotlicffi-1.1.0.0/lib/python3.11/site-packages/brotlicffi/__init__.py", line 3, in <module>
brotlicffi-aarch64-darwin>     from ._api import (
brotlicffi-aarch64-darwin>   File "/nix/store/w3cynm10q7zrjg8pmf19d83mkkrvki93-python3.11-brotlicffi-1.1.0.0/lib/python3.11/site-packages/brotlicffi/_api.py", line 5, in <module>
brotlicffi-aarch64-darwin>     from ._brotlicffi import ffi, lib
brotlicffi-aarch64-darwin> ImportError: dlopen(/nix/store/w3cynm10q7zrjg8pmf19d83mkkrvki93-python3.11-brotlicffi-1.1.0.0/lib/python3.11/site-packages/brotlicffi/_brotlicffi.abi3.so, 0x0002): Library not loaded: /nix/store/ykb4jj03p0vpac2dxqaylcyplxgq20cx-brotli-1.1.0/lib/libbrotlienc.1.dylib
brotlicffi-aarch64-darwin>   Referenced from: <no uuid> /nix/store/w3cynm10q7zrjg8pmf19d83mkkrvki93-python3.11-brotlicffi-1.1.0.0/lib/python3.11/site-packages/brotlicffi/_brotlicffi.abi3.so
brotlicffi-aarch64-darwin>   Reason: tried: '/nix/store/ykb4jj03p0vpac2dxqaylcyplxgq20cx-brotli-1.1.0/lib/libbrotlienc.1.dylib' (no such file), '/usr/local/lib/libbrotlienc.1.dylib' (no such file), '/usr/lib/libbrotlienc.1.dylib' (no such file, not in dyld cache)
```
