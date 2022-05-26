From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.functorch: init at 0.1.1
Date: Thu, 26 May 2022 06:08:46 +0000
Message-ID: <174248.c1138189190@nixpkgs.nixlore.dev>
In-Reply-To: <174248@nixpkgs.nixlore.dev>
References: <174248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174248#issuecomment-1138189190
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I packaged expecttest now and tried enabling the test suite but functorch is failing the test suite with errors that look like
```
______________________ ERROR collecting test/test_ops.py _______________________
ImportError while importing test module '/build/source/test/test_ops.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_ops.py:19: in <module>
    from common_utils import (
test/common_utils.py:9: in <module>
    import functorch
functorch/__init__.py:7: in <module>
    from . import _C
E   ImportError: cannot import name '_C' from partially initialized module 'functorch' (most likely due to a circular import) (/build/source/functorch/__init__.py)
```
I tried adding
```nix
  preCheck = ''
    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
  '';
```
but to no avail.

Any ideas?
