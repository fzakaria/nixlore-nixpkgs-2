From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Thu, 24 Aug 2023 01:40:51 +0000
Message-ID: <250953.c1690860200@nixpkgs.nixlore.dev>
In-Reply-To: <250953@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#issuecomment-1690860200
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250953` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gramps
- gramps.dist

Error Log
```
gramps> ======================================================================
gramps> ERROR: gramps.gen.lib.test.schema_test (unittest.loader._FailedTest)
gramps> ----------------------------------------------------------------------
gramps> ImportError: Failed to import test module: gramps.gen.lib.test.schema_test
gramps> Traceback (most recent call last):
gramps>   File "/nix/store/izmxx6s0nl1mcwvl8a5wisckqd9vbmjw-python3-3.10.12/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
gramps>     module = self._get_module_from_name(name)
gramps>   File "/nix/store/izmxx6s0nl1mcwvl8a5wisckqd9vbmjw-python3-3.10.12/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
gramps>     __import__(name)
gramps>   File "/build/source/gramps/gen/lib/test/schema_test.py", line 26, in <module>
gramps>     import jsonschema
gramps> ModuleNotFoundError: No module named 'jsonschema'
gramps>
gramps>
gramps> ======================================================================
gramps> ERROR: gramps.gen.merge.test.merge_ref_test (unittest.loader._FailedTest)
gramps> ----------------------------------------------------------------------
gramps> ImportError: Failed to import test module: gramps.gen.merge.test.merge_ref_test
gramps> Traceback (most recent call last):
gramps>   File "/nix/store/izmxx6s0nl1mcwvl8a5wisckqd9vbmjw-python3-3.10.12/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
gramps>     module = self._get_module_from_name(name)
gramps>   File "/nix/store/izmxx6s0nl1mcwvl8a5wisckqd9vbmjw-python3-3.10.12/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
gramps>     __import__(name)
gramps>   File "/build/source/gramps/gen/merge/test/merge_ref_test.py", line 31, in <module>
gramps>     import lxml.etree as ET
gramps> ModuleNotFoundError: No module named 'lxml'
gramps>
gramps>
gramps> ======================================================================
gramps> ERROR: gramps.plugins.test.imports_test (unittest.loader._FailedTest)
gramps> ----------------------------------------------------------------------
gramps> ImportError: Failed to import test module: gramps.plugins.test.imports_test
gramps> Traceback (most recent call last):
gramps>   File "/build/source/gramps/plugins/test/imports_test.py", line 55, in <module>
gramps>     locale.setlocale(locale.LC_ALL, 'en_US.utf8')
gramps>   File "/nix/store/izmxx6s0nl1mcwvl8a5wisckqd9vbmjw-python3-3.10.12/lib/python3.10/locale.py", line 620, in setlocale
gramps>     return _setlocale(category, locale)
gramps> locale.Error: unsupported locale setting
gramps>
gramps> During handling of the above exception, another exception occurred:
gramps>
gramps> Traceback (most recent call last):
gramps>   File "/nix/store/izmxx6s0nl1mcwvl8a5wisckqd9vbmjw-python3-3.10.12/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
gramps>     module = self._get_module_from_name(name)
gramps>   File "/nix/store/izmxx6s0nl1mcwvl8a5wisckqd9vbmjw-python3-3.10.12/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
gramps>     __import__(name)
gramps>   File "/build/source/gramps/plugins/test/imports_test.py", line 57, in <module>
gramps>     locale.setlocale(locale.LC_ALL, 'English_United States')
gramps>   File "/nix/store/izmxx6s0nl1mcwvl8a5wisckqd9vbmjw-python3-3.10.12/lib/python3.10/locale.py", line 620, in setlocale
gramps>     return _setlocale(category, locale)
gramps> locale.Error: unsupported locale setting
gramps>
gramps>
gramps> ======================================================================
gramps> FAIL: test3b_delete_tree_constraint (gramps.test.test.test_util_test.Test3)
gramps> ----------------------------------------------------------------------
gramps> Traceback (most recent call last):
gramps>   File "/build/source/gramps/test/test/test_util_test.py", line 183, in test3b_delete_tree_constraint
gramps>     self.assertFalse(err is None,
gramps> AssertionError: True is not false : deltree on '/build/test_junk' raises TestError
```
