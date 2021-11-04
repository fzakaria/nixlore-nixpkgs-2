From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pytorch-metric-learning: tests fail on master
Date: Thu, 04 Nov 2021 12:21:27 +0000
Message-ID: <114740.c960790597@nixpkgs.nixlore.dev>
In-Reply-To: <114740@nixpkgs.nixlore.dev>
References: <114740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114740#issuecomment-960790597
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New failure:
```
============================= test session starts ==============================
platform linux -- Python 3.9.6, pytest-6.2.5, py-1.10.0, pluggy-1.0.0
rootdir: /build/source
collected 123 items / 1 error / 8 deselected / 114 selected                    

==================================== ERRORS ====================================
________________ ERROR collecting tests/utils/test_inference.py ________________
ImportError while importing test module '/build/source/tests/utils/test_inference.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/utils/test_inference.py:4: in <module>
    import faiss
E   ModuleNotFoundError: No module named 'faiss'
=============================== warnings summary ===============================
src/pytorch_metric_learning/utils/common_functions.py:394
src/pytorch_metric_learning/utils/common_functions.py:394
  /build/source/src/pytorch_metric_learning/utils/common_functions.py:394: DeprecationWarning: invalid escape sequence \.
    regex_wrapper("best[0-9]+\.pth$") if best else regex_wrapper("[0-9]+\.pth$")

src/pytorch_metric_learning/utils/common_functions.py:396
  /build/source/src/pytorch_metric_learning/utils/common_functions.py:396: DeprecationWarning: invalid escape sequence \.
    epoch_regex = regex_wrapper("[0-9]+\.pth$")

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
ERROR tests/utils/test_inference.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 8 deselected, 3 warnings, 1 error in 2.14s ==================
```
