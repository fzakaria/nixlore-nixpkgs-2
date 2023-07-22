From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sat, 22 Jul 2023 15:27:44 +0000
Message-ID: <241537.rc1271309770@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1270986171@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1270986171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1271309770
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +        rm Orange/tests/test_url_reader.py # uses network
> +        rm Orange/tests/test_ada_boost.py # broken: The 'base_estimator' parameter of AdaBoostRegressor must be an object implementing 'fit' and 'predict' or a str among {'deprecated'}. Got None instead.
> +      '';
> +
> +      checkPhase = ''
> +        runHook preCheck
> +        ${python.interpreter} -m unittest -b -v ./Orange/**/test*.py

unittest discover causes import issues

I am then running the tests based on files

Example of failed case:
```
python3.10-orange3-tests> /build/source/Orange/tests/test_doctest.py:80: UserWarning: Unimportable module: Orange.data.sql.backend.postgres
python3.10-orange3-tests>   warnings.warn('Unimportable module: {}'.format(module))
python3.10-orange3-tests> /build/source/Orange/tests/test_doctest.py:80: UserWarning: Unimportable module: Orange.data.sql.backend.mssql
python3.10-orange3-tests>   warnings.warn('Unimportable module: {}'.format(module))
python3.10-orange3-tests> /build/source/Orange/tests/test_doctest.py:80: UserWarning: Unimportable module: Orange.regression.xgb
python3.10-orange3-tests>   warnings.warn('Unimportable module: {}'.format(module))
python3.10-orange3-tests> /build/source/Orange/tests/test_doctest.py:80: UserWarning: Unimportable module: Orange.regression.catgb
python3.10-orange3-tests>   warnings.warn('Unimportable module: {}'.format(module))
python3.10-orange3-tests> /build/source/Orange/tests/test_doctest.py:80: UserWarning: Unimportable module: Orange.modelling.xgb
python3.10-orange3-tests>   warnings.warn('Unimportable module: {}'.format(module))
python3.10-orange3-tests> /build/source/Orange/tests/test_doctest.py:80: UserWarning: Unimportable module: Orange.modelling.catgb
python3.10-orange3-tests>   warnings.warn('Unimportable module: {}'.format(module))
python3.10-orange3-tests> /build/source/Orange/tests/test_doctest.py:80: UserWarning: Unimportable module: Orange.classification.catgb
python3.10-orange3-tests>   warnings.warn('Unimportable module: {}'.format(module))
python3.10-orange3-tests> /build/source/Orange/tests/test_doctest.py:80: UserWarning: Unimportable module: Orange.classification.xgb
python3.10-orange3-tests>   warnings.warn('Unimportable module: {}'.format(module))
python3.10-orange3-tests> Traceback (most recent call last):
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/runpy.py", line 196, in _run_module_as_main
python3.10-orange3-tests>     return _run_code(code, main_globals, None,
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/runpy.py", line 86, in _run_code
python3.10-orange3-tests>     exec(code, run_globals)
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/__main__.py", line 18, in <module>
python3.10-orange3-tests>     main(module=None)
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/main.py", line 100, in __init__
python3.10-orange3-tests>     self.parseArgs(argv)
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/main.py", line 124, in parseArgs
python3.10-orange3-tests>     self._do_discovery(argv[2:])
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/main.py", line 244, in _do_discovery
python3.10-orange3-tests>     self.createTests(from_discovery=True, Loader=Loader)
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/main.py", line 154, in createTests
python3.10-orange3-tests>     self.test = loader.discover(self.start, self.pattern, self.top)
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/loader.py", line 349, in discover
python3.10-orange3-tests>     tests = list(self._find_tests(start_dir, pattern))
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/loader.py", line 414, in _find_tests
python3.10-orange3-tests>     yield from self._find_tests(full_path, pattern, namespace)
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/loader.py", line 405, in _find_tests
python3.10-orange3-tests>     tests, should_recurse = self._find_test_path(
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/loader.py", line 468, in _find_test_path
python3.10-orange3-tests>     name = self._get_name_from_path(full_path)
python3.10-orange3-tests>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/unittest/loader.py", line 371, in _get_name_from_path
python3.10-orange3-tests>     assert not _relpath.startswith('..'), "Path must be within the project"
python3.10-orange3-tests> AssertionError: Path must be within the project
```
