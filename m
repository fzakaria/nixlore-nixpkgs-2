From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.24.1 -> 0.25.0
Date: Wed, 07 Apr 2021 15:16:59 +0000
Message-ID: <118729.rc608751176@nixpkgs.nixlore.dev>
In-Reply-To: <118729.rc608684641@nixpkgs.nixlore.dev>
References: <118729@nixpkgs.nixlore.dev> <118729.rc608684641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118729#discussion_r608751176
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tweedledum/default.nix b/pkgs/development/python-modules/tweedledum/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  pythonImportsCheck = [ "tweedledum" ];
> +
> +  # TODO: use pytest, but had issues with finding the correct directories
> +  checkPhase = ''
> +    python -m unittest discover -s ./python/test -t .
> +  '';

With the suggested change:
```
________________ ERROR collecting python/test/test_BitVector.py ________________
ImportError while importing test module '/build/source/python/test/test_BitVector.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/5470xw15wnn972ap0c4f7q642z4nvh6f-python3-3.8.8/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
python/test/test_BitVector.py:10: in <module>
    from tweedledum.bool_function_compiler import BitVec
python/tweedledum/__init__.py:5: in <module>
    from ._tweedledum import *
E   ModuleNotFoundError: No module named 'tweedledum._tweedledum'
______________ ERROR collecting python/test/test_BoolFunction.py _______________
ImportError while importing test module '/build/source/python/test/test_BoolFunction.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/5470xw15wnn972ap0c4f7q642z4nvh6f-python3-3.8.8/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
python/test/test_BoolFunction.py:7: in <module>
    from tweedledum.bool_function_compiler import BitVec, BoolFunction
python/tweedledum/__init__.py:5: in <module>
    from ._tweedledum import *
E   ModuleNotFoundError: No module named 'tweedledum._tweedledum'
_________________ ERROR collecting python/test/test_Circuit.py _________________
ImportError while importing test module '/build/source/python/test/test_Circuit.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/5470xw15wnn972ap0c4f7q642z4nvh6f-python3-3.8.8/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
python/test/test_Circuit.py:7: in <module>
    from tweedledum.ir import Circuit
python/tweedledum/__init__.py:5: in <module>
    from ._tweedledum import *
E   ModuleNotFoundError: No module named 'tweedledum._tweedledum'
=========================== short test summary info ============================
ERROR python/test/test_BitVector.py
ERROR python/test/test_BoolFunction.py
ERROR python/test/test_Circuit.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 3 errors in 0.37s ===============================
builder for '/nix/store/m90fn5fjd3wld2j1hqnky7j115xhn1cx-python3.8-tweedledum-1.0.0.drv' failed with exit code 2
```
