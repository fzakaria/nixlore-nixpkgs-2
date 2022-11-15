From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latexify-py: init at 0.2.0
Date: Tue, 15 Nov 2022 23:52:55 +0000
Message-ID: <201349.c1316043709@nixpkgs.nixlore.dev>
In-Reply-To: <201349@nixpkgs.nixlore.dev>
References: <201349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201349#issuecomment-1316043709
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add `pytestCheckHook` to `checkInputs`.

When I do so, I hit the following issue which I am unable to fix :-/

```
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.10.8, pytest-7.1.3, pluggy-1.0.0
rootdir: /private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source
collected 14 items / 9 errors                                                  

==================================== ERRORS ====================================
_______________ ERROR collecting src/latexify/analyzers_test.py ________________
ImportError while importing test module '/private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/analyzers_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x7mgi8y8r1aaww2q9xmh5pm3gvsynh0v-python3-3.10.8/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'latexify.analyzers_test'
_______________ ERROR collecting src/latexify/ast_utils_test.py ________________
ImportError while importing test module '/private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/ast_utils_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x7mgi8y8r1aaww2q9xmh5pm3gvsynh0v-python3-3.10.8/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'latexify.ast_utils_test'
________________ ERROR collecting src/latexify/frontend_test.py ________________
ImportError while importing test module '/private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/frontend_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x7mgi8y8r1aaww2q9xmh5pm3gvsynh0v-python3-3.10.8/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'latexify.frontend_test'
______________ ERROR collecting src/latexify/math_symbols_test.py ______________
ImportError while importing test module '/private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/math_symbols_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x7mgi8y8r1aaww2q9xmh5pm3gvsynh0v-python3-3.10.8/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'latexify.math_symbols_test'
_________________ ERROR collecting src/latexify/parser_test.py _________________
ImportError while importing test module '/private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/parser_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x7mgi8y8r1aaww2q9xmh5pm3gvsynh0v-python3-3.10.8/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'latexify.parser_test'
_________________ ERROR collecting src/latexify/test_utils.py __________________
import file mismatch:
imported module 'latexify.test_utils' has this __file__ attribute:
  /nix/store/6rvx9yz5kyc96nryj47mnggxhs1mabmy-python3.10-latexify-0.2.0/lib/python3.10/site-packages/latexify/test_utils.py
which is not the same as the test file we want to collect:
  /private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/test_utils.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
________ ERROR collecting src/latexify/codegen/function_codegen_test.py ________
ImportError while importing test module '/private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/codegen/function_codegen_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x7mgi8y8r1aaww2q9xmh5pm3gvsynh0v-python3-3.10.8/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'latexify.codegen.function_codegen_test'
____ ERROR collecting src/latexify/transformers/assignment_reducer_test.py _____
ImportError while importing test module '/private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/transformers/assignment_reducer_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x7mgi8y8r1aaww2q9xmh5pm3gvsynh0v-python3-3.10.8/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'latexify.transformers.assignment_reducer_test'
____ ERROR collecting src/latexify/transformers/identifier_replacer_test.py ____
ImportError while importing test module '/private/tmp/nix-build-python3.10-latexify-0.2.0.drv-0/source/src/latexify/transformers/identifier_replacer_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x7mgi8y8r1aaww2q9xmh5pm3gvsynh0v-python3-3.10.8/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'latexify.transformers.identifier_replacer_test'
=========================== short test summary info ============================
ERROR src/latexify/analyzers_test.py
ERROR src/latexify/ast_utils_test.py
ERROR src/latexify/frontend_test.py
ERROR src/latexify/math_symbols_test.py
ERROR src/latexify/parser_test.py
ERROR src/latexify/test_utils.py
ERROR src/latexify/codegen/function_codegen_test.py
ERROR src/latexify/transformers/assignment_reducer_test.py
ERROR src/latexify/transformers/identifier_replacer_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 9 errors in 0.06s ===============================
```
