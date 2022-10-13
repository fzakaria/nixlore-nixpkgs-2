From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: disable obsolete features at compile-time
Date: Thu, 13 Oct 2022 20:18:13 +0000
Message-ID: <192877.c1278132458@nixpkgs.nixlore.dev>
In-Reply-To: <192877@nixpkgs.nixlore.dev>
References: <192877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192877#issuecomment-1278132458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error log isn't very revealing:
```
____________________ ERROR collecting tests/test_sqlite3.py ____________________
ImportError while importing test module '/build/freezegun-1.2.2/tests/test_sqlite3.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/g6kxnmy0j1xg8cvwhhjgiqwkp9bysdnl-python3-3.10.7/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_sqlite3.py:3: in <module>
    import sqlite3
/nix/store/g6kxnmy0j1xg8cvwhhjgiqwkp9bysdnl-python3-3.10.7/lib/python3.10/sqlite3/__init__.py:57: in <module>
    from sqlite3.dbapi2 import *
/nix/store/g6kxnmy0j1xg8cvwhhjgiqwkp9bysdnl-python3-3.10.7/lib/python3.10/sqlite3/dbapi2.py:27: in <module>
    from _sqlite3 import *
E   ModuleNotFoundError: No module named '_sqlite3'
=========================== short test summary info ============================
ERROR tests/test_sqlite3.py
```
