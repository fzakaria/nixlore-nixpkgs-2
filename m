From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: 2.7.1 -> 2.8.0
Date: Thu, 07 Oct 2021 05:07:05 +0000
Message-ID: <140831.c937449340@nixpkgs.nixlore.dev>
In-Reply-To: <140831@nixpkgs.nixlore.dev>
References: <140831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140831#issuecomment-937449340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build `python3.pkgs.pikepdf`:
```
Check whether the following modules can be imported: pikepdf
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
  File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 850, in exec_module
  File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
  File "/nix/store/2lsz0fl5sq479b3frb5abzh1mzbgjl9k-python3.9-pikepdf-3.1.0/lib/python3.9/site-packages/pikepdf/__init__.py", line 71, in <module>
    from . import _methods, codec
  File "/nix/store/2lsz0fl5sq479b3frb5abzh1mzbgjl9k-python3.9-pikepdf-3.1.0/lib/python3.9/site-packages/pikepdf/_methods.py", line 924, in <module>
    class Extend_ObjectMapping:
  File "/nix/store/2lsz0fl5sq479b3frb5abzh1mzbgjl9k-python3.9-pikepdf-3.1.0/lib/python3.9/site-packages/pikepdf/_methods.py", line 149, in class_augment
    raise RuntimeError(  # pragma: no cover
RuntimeError: C++ <class 'pikepdf._qpdf._ObjectMapping'> and Python <class 'pikepdf._methods.Extend_ObjectMapping'> both define the same non-abstract method keys: <instancemethod keys at 0x7ffff74123a0>, <function Extend_ObjectMapping.keys at 0x7ffff5aa8670>
```
EDIT: Already fixed in #140688.
