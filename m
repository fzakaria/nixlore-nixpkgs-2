From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Thu, 24 Aug 2023 09:02:34 +0000
Message-ID: <250953.c1691295013@nixpkgs.nixlore.dev>
In-Reply-To: <250953@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#issuecomment-1691295013
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got some of the errors fixed, but some test are still failing:
```
gramps> ERROR: gramps.plugins.test.imports_test (unittest.loader._FailedTest)
gramps> ----------------------------------------------------------------------
gramps> ImportError: Failed to import test module: gramps.plugins.test.imports_test
gramps> Traceback (most recent call last):
gramps>   File "/build/source/gramps/plugins/test/imports_test.py", line 55, in <module>
gramps>     locale.setlocale(locale.LC_ALL, 'en_US.utf8')
gramps>   File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/locale.py", line 620, in setlocale
gramps>     return _setlocale(category, locale)
gramps> locale.Error: unsupported locale setting
gramps> During handling of the above exception, another exception occurred:
gramps> Traceback (most recent call last):
gramps>   File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
gramps>     module = self._get_module_from_name(name)
gramps>   File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
gramps>     __import__(name)
gramps>   File "/build/source/gramps/plugins/test/imports_test.py", line 57, in <module>
gramps>     locale.setlocale(locale.LC_ALL, 'English_United States')
gramps>   File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/locale.py", line 620, in setlocale
gramps>     return _setlocale(category, locale)
gramps> locale.Error: unsupported locale setting
gramps> ======================================================================
gramps> FAIL: test3b_delete_tree_constraint (gramps.test.test.test_util_test.Test3)
gramps> ----------------------------------------------------------------------
gramps> Traceback (most recent call last):
gramps>   File "/build/source/gramps/test/test/test_util_test.py", line 183, in test3b_delete_tree_constraint
gramps>     self.assertFalse(err is None,
gramps> AssertionError: True is not false : deltree on '/build/test_junk' raises TestError
gramps> ----------------------------------------------------------------------
gramps> Ran 21888 tests in 629.499s
gramps> FAILED (failures=1, errors=1, skipped=55)
gramps> ERROR: Unit test failure.
error: builder for '/nix/store/3hifc4zj85l6hm2jggr985a0xahm7cqn-gramps-5.1.6.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       >   File "/build/source/gramps/test/test/test_util_test.py", line 183, in test3b_delete_tree_constraint
       >     self.assertFalse(err is None,
       > AssertionError: True is not false : deltree on '/build/test_junk' raises TestError
       >
       > ----------------------------------------------------------------------
       > Ran 21888 tests in 629.499s
       >
       > FAILED (failures=1, errors=1, skipped=55)
       > ERROR: Unit test failure.
       For full logs, run 'nix log /nix/store/3hifc4zj85l6hm2jggr985a0xahm7cqn-gramps-5.1.6.drv'.
```
Can I set the locale during the testing phase? And what should it be set to?
