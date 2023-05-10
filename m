From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Wed, 10 May 2023 15:55:44 +0000
Message-ID: <230881.c1542445148@nixpkgs.nixlore.dev>
In-Reply-To: <230881@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#issuecomment-1542445148
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh oops, realized I pushed this too soon. pytorch doesn't like how patchelf is causing page misalignments:
```
Check whether the following modules can be imported: torch
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/ysd0w2ffcn21snv39770gna78wcf524j-python3-3.10.11/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/mk0zjy8dmlhwpagvhqxxa0v2g9l90npq-python3.10-torch-2.0.0/lib/python3.10/site-packages/torch/__init__.py", line 229, in <module>
    from torch._C import *  # noqa: F403
ImportError: librocfft.so.0: ELF load command address/offset not page-aligned
```
It looks like this might be a bug upstream with patchelf (https://github.com/NixOS/patchelf/issues/492). I'm going to mark this as a draft until I can find another way. (probably just by moving the device libs to `buildInputs` & adding the per-device libraries to the CMake target)
