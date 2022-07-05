From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mypy:_0.941_=E2=86=92_0.961?=
Date: Tue, 05 Jul 2022 22:47:05 +0000
Message-ID: <179842.c1175576376@nixpkgs.nixlore.dev>
In-Reply-To: <179842@nixpkgs.nixlore.dev>
References: <179842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179842#issuecomment-1175576376
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.baselines breakage seems unrelated to this merge request:
```
==================================== ERRORS ====================================
____________ ERROR collecting tests/crypt/test__cryptography_rsa.py ____________
ImportError while importing test module '/build/google-auth-2.6.6/tests/crypt/test__cryptography_rsa.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/crypt/test__cryptography_rsa.py:18: in <module>
    from cryptography.hazmat.primitives.asymmetric import rsa
E   ModuleNotFoundError: No module named 'cryptography'
__________________ ERROR collecting tests/crypt/test_es256.py __________________
ImportError while importing test module '/build/google-auth-2.6.6/tests/crypt/test_es256.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/crypt/test_es256.py:19: in <module>
    from cryptography.hazmat.primitives.asymmetric import ec
E   ModuleNotFoundError: No module named 'cryptography'
____________ ERROR collecting tests/transport/test__mtls_helper.py _____________
ImportError while importing test module '/build/google-auth-2.6.6/tests/transport/test__mtls_helper.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/transport/test__mtls_helper.py:19: in <module>
    from OpenSSL import crypto
E   ModuleNotFoundError: No module named 'OpenSSL'
______________ ERROR collecting tests/transport/test_requests.py _______________
ImportError while importing test module '/build/google-auth-2.6.6/tests/transport/test_requests.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/transport/test_requests.py:22: in <module>
    import OpenSSL
E   ModuleNotFoundError: No module named 'OpenSSL'
_______________ ERROR collecting tests/transport/test_urllib3.py _______________
ImportError while importing test module '/build/google-auth-2.6.6/tests/transport/test_urllib3.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/transport/test_urllib3.py:19: in <module>
    import OpenSSL
E   ModuleNotFoundError: No module named 'OpenSSL'
=========================== short test summary info ============================
ERROR tests/crypt/test__cryptography_rsa.py
ERROR tests/crypt/test_es256.py
ERROR tests/transport/test__mtls_helper.py
ERROR tests/transport/test_requests.py
ERROR tests/transport/test_urllib3.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 1.63s ===============================
error: builder for '/nix/store/5xk1r9g9b3zgrxazmkz1c3nrfn7yn6ik-python3.10-google-auth-2.6.6.drv' failed with exit code 2;
```
