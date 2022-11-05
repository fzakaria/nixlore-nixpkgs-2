From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysqlcipher3: fix build
Date: Sat, 05 Nov 2022 13:56:27 +0000
Message-ID: <199105.c1304551299@nixpkgs.nixlore.dev>
In-Reply-To: <199105@nixpkgs.nixlore.dev>
References: <199105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199105#issuecomment-1304551299
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package uses an implicit testphase that produces some failures that should likely get addressed.
```
pysqlcipher3> test (unittest.loader._FailedTest) ... ERROR
pysqlcipher3> lib.test (unittest.loader._FailedTest) ... ERROR
pysqlcipher3> 
pysqlcipher3> ======================================================================
pysqlcipher3> ERROR: test (unittest.loader._FailedTest)
pysqlcipher3> ----------------------------------------------------------------------
pysqlcipher3> ImportError: Failed to import test module: test
pysqlcipher3> Traceback (most recent call last):
pysqlcipher3>   File "/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/lib/python3.10/unittest/loader.py", line 154, in loadTestsFromName
pysqlcipher3>     module = __import__(module_name)
pysqlcipher3>   File "/build/pysqlcipher3-1.1.0/lib/test/__init__.py", line 29, in <module>
pysqlcipher3>     from pysqlcipher3.test.python3 import suite
pysqlcipher3>   File "/nix/store/xrgj75za40lg5znkrh0hz6v472icsinv-python3.10-pysqlcipher3-1.1.0/lib/python3.10/site-packages/pysqlcipher3/test/__init__.py", line 29, in <module>
pysqlcipher3>     from pysqlcipher3.test.python3 import suite
pysqlcipher3>   File "/nix/store/xrgj75za40lg5znkrh0hz6v472icsinv-python3.10-pysqlcipher3-1.1.0/lib/python3.10/site-packages/pysqlcipher3/test/python3/__init__.py", line 25, in <module>
pysqlcipher3>     from pysqlcipher3.test.python3 import (dbapi, dump, factory, hooks, regression,
pysqlcipher3>   File "/nix/store/xrgj75za40lg5znkrh0hz6v472icsinv-python3.10-pysqlcipher3-1.1.0/lib/python3.10/site-packages/pysqlcipher3/test/python3/dbapi.py", line 31, in <module>
pysqlcipher3>     from test.support import TESTFN, unlink
pysqlcipher3> ImportError: cannot import name 'TESTFN' from 'test.support' (/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/lib/python3.10/test/support/__init__.py)
pysqlcipher3> 
pysqlcipher3> 
pysqlcipher3> ======================================================================
pysqlcipher3> ERROR: lib.test (unittest.loader._FailedTest)
pysqlcipher3> ----------------------------------------------------------------------
pysqlcipher3> ImportError: Failed to import test module: lib.test
pysqlcipher3> Traceback (most recent call last):
pysqlcipher3>   File "/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/lib/python3.10/unittest/loader.py", line 470, in _find_test_path
pysqlcipher3>     package = self._get_module_from_name(name)
pysqlcipher3>   File "/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
pysqlcipher3>     __import__(name)
pysqlcipher3>   File "/build/pysqlcipher3-1.1.0/lib/test/__init__.py", line 29, in <module>
pysqlcipher3>     from pysqlcipher3.test.python3 import suite
pysqlcipher3>   File "/nix/store/xrgj75za40lg5znkrh0hz6v472icsinv-python3.10-pysqlcipher3-1.1.0/lib/python3.10/site-packages/pysqlcipher3/test/__init__.py", line 29, in <module>
pysqlcipher3>     from pysqlcipher3.test.python3 import suite
pysqlcipher3>   File "/nix/store/xrgj75za40lg5znkrh0hz6v472icsinv-python3.10-pysqlcipher3-1.1.0/lib/python3.10/site-packages/pysqlcipher3/test/python3/__init__.py", line 25, in <module>
pysqlcipher3>     from pysqlcipher3.test.python3 import (dbapi, dump, factory, hooks, regression,
pysqlcipher3>   File "/nix/store/xrgj75za40lg5znkrh0hz6v472icsinv-python3.10-pysqlcipher3-1.1.0/lib/python3.10/site-packages/pysqlcipher3/test/python3/dbapi.py", line 31, in <module>
pysqlcipher3>     from test.support import TESTFN, unlink
pysqlcipher3> ImportError: cannot import name 'TESTFN' from 'test.support' (/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/lib/python3.10/test/support/__init__.py)
pysqlcipher3> 
pysqlcipher3> 
pysqlcipher3> ----------------------------------------------------------------------
pysqlcipher3> Ran 2 tests in 0.001s
