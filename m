From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: 2.4.0 -> 2.5.2
Date: Mon, 17 May 2021 21:59:39 +0000
Message-ID: <122943.c842670233@nixpkgs.nixlore.dev>
In-Reply-To: <122943@nixpkgs.nixlore.dev>
References: <122943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122943#issuecomment-842670233
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me on macos 10.15
```
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.8.9, pytest-6.2.3, py-1.10.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.8-pythonnet-2.5.2.drv-0/pythonnet-2.5.2, configfile: setup.cfg
collected 0 items / 1 error                                                    

==================================== ERRORS ====================================
________________________ ERROR collecting test session _________________________
/nix/store/kz0lkr3nvqbzq7idiil10cak77prxah6-python3-3.8.9/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
<frozen importlib._bootstrap>:1014: in _gcd_import
    ???
<frozen importlib._bootstrap>:991: in _find_and_load
    ???
<frozen importlib._bootstrap>:975: in _find_and_load_unlocked
    ???
<frozen importlib._bootstrap>:671: in _load_unlocked
    ???
/nix/store/46w02m94mcz1sqxyhqvqz68fb9izlnb3-python3.8-pytest-6.2.3/lib/python3.8/site-packages/_pytest/assertion/rewrite.py:170: in exec_module
    exec(co, module.__dict__)
src/tests/conftest.py:13: in <module>
    import clr
E   ImportError: System.DllNotFoundException: Could not load libpython3.8.dylib with flags RTLD_NOW | RTLD_GLOBAL: dlopen(libpython3.8.dylib, 10): image not found
E     at Python.Runtime.Platform.DarwinLoader.Load (System.String dllToLoad) [0x00043] in <31d5b9a19e1244f8b7560e40640bc1ec>:0 
E     at Python.Runtime.Runtime.Initialize (System.Boolean initSigs) [0x00520] in <31d5b9a19e1244f8b7560e40640bc1ec>:0 
E     at Python.Runtime.PythonEngine.Initialize (System.Collections.Generic.IEnumerable`1[T] args, System.Boolean setSysArgv, System.Boolean initSigs) [0x00014] in <31d5b9a19e1244f8b7560e40640bc1ec>:0 
E     at Python.Runtime.PythonEngine.Initialize (System.Boolean setSysArgv, System.Boolean initSigs) [0x00005] in <31d5b9a19e1244f8b7560e40640bc1ec>:0 
E     at Python.Runtime.PythonEngine.InitExt () [0x00000] in <31d5b9a19e1244f8b7560e40640bc1ec>:0
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.63s ===============================
```
