From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] python3Packages.deepdiff: fix build
Date: Sat, 17 Apr 2021 12:20:04 +0000
Message-ID: <119703.rc615248876@nixpkgs.nixlore.dev>
In-Reply-To: <119703.patch.a63e80407da4@nixpkgs.nixlore.dev>
References: <119703@nixpkgs.nixlore.dev> <119703.patch.a63e80407da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119703#discussion_r615248876
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clevercsv/default.nix b/pkgs/development/python-modules/clevercsv/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "clevercsv"
> +    "clevercsv.cparser"
> +  ];
> +
> +  # tests cannot import clevercsv package
> +  doCheck = false;

```
running install tests
test_consistency (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: test_consistency (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_consistency
Traceback (most recent call last):
  File "/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/test_unit/test_consistency.py", line 12, in <module>
    from clevercsv.consistency import get_best_set
  File "/build/source/clevercsv/__init__.py", line 7, in <module>
    from .cparser_util import field_size_limit
  File "/build/source/clevercsv/cparser_util.py", line 10, in <module>
    from .cparser import Parser, Error as ParserError
ModuleNotFoundError: No module named 'clevercsv.cparser'


----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
```
Looking for ideas here. The pythonImportTest works.
