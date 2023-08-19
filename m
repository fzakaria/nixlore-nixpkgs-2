From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numexpr: 2.8.4 -> 2.8.5
Date: Sat, 19 Aug 2023 13:16:16 +0000
Message-ID: <249791.c1684941631@nixpkgs.nixlore.dev>
In-Reply-To: <249791@nixpkgs.nixlore.dev>
References: <249791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249791#issuecomment-1684941631
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump seems to break python310Packages.tables
```
tables> ======================================================================
tables> ERROR: None (tables.tests.test_queries.ScalarTableUsageTestCase)
tables> ----------------------------------------------------------------------
tables> Traceback (most recent call last):
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/tests/test_queries.py", line 643, in test_unsupported_object
tables>     self.assertRaises(TypeError, self.table.where, '[]')
tables>   File "/nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/lib/python3.10/unittest/case.py", line 738, in assertRaises
tables>     return context.handle('assertRaises', args, kwargs)
tables>   File "/nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/lib/python3.10/unittest/case.py", line 201, in handle
tables>     callable_obj(*args, **kwargs)
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/table.py", line 1458, in where
tables>     return self._where(condition, condvars, start, stop, step)
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/table.py", line 1476, in _where
tables>     compiled = self._compile_condition(condition, condvars)
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/table.py", line 1334, in _compile_condition
tables>     compiled = compile_condition(condition, typemap, indexedcols)
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/conditions.py", line 393, in compile_condition
tables>     expr = ne.necompiler.stringToExpression(condition, typemap, {})
tables>   File "/nix/store/irywvhsb58b3ad0l2pgva425qhqn0w76-python3.10-numexpr-2.8.5/lib/python3.10/site-packages/numexpr/necompiler.py", line 274, in stringToExpression
tables>     raise ValueError(f'Expression {s} has forbidden control characters.')
tables> ValueError: Expression [] has forbidden control characters.
tables>
tables> ======================================================================
tables> ERROR: None (tables.tests.test_queries.ScalarTableUsageTestCase)
tables> ----------------------------------------------------------------------
tables> Traceback (most recent call last):
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/tests/test_queries.py", line 650, in test_unsupported_syntax
tables>     self.assertRaises(TypeError, self.table.where, 'c_bool[0]')
tables>   File "/nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/lib/python3.10/unittest/case.py", line 738, in assertRaises
tables>     return context.handle('assertRaises', args, kwargs)
tables>   File "/nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/lib/python3.10/unittest/case.py", line 201, in handle
tables>     callable_obj(*args, **kwargs)
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/table.py", line 1458, in where
tables>     return self._where(condition, condvars, start, stop, step)
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/table.py", line 1476, in _where
tables>     compiled = self._compile_condition(condition, condvars)
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/table.py", line 1334, in _compile_condition
tables>     compiled = compile_condition(condition, typemap, indexedcols)
tables>   File "/nix/store/zxv9vwfkaz2wd5a7bz2prmx5zm1gs88b-python3.10-tables-3.8.0/lib/python3.10/site-packages/tables/conditions.py", line 393, in compile_condition
tables>     expr = ne.necompiler.stringToExpression(condition, typemap, {})
tables>   File "/nix/store/irywvhsb58b3ad0l2pgva425qhqn0w76-python3.10-numexpr-2.8.5/lib/python3.10/site-packages/numexpr/necompiler.py", line 274, in stringToExpression
tables>     raise ValueError(f'Expression {s} has forbidden control characters.')
tables> ValueError: Expression c_bool[0] has forbidden control characters.
tables>
tables> ----------------------------------------------------------------------
tables> Ran 6702 tests in 1069.925s
tables>
tables> FAILED (errors=2, skipped=58)
error: builder for '/nix/store/82d1bpsp19dl12c17ssqxg0557qwyzds-python3.10-tables-3.8.0.drv' failed with exit code 1;
```

https://github.com/PyTables/PyTables/pull/1046 seems to fix it.
