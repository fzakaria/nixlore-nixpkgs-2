From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Mon, 09 May 2022 18:30:57 +0000
Message-ID: <163964.rc868305024@nixpkgs.nixlore.dev>
In-Reply-To: <163964.rc867977800@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.rc867977800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r868305024
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "click >=7.0, <8.0" "click >=7.0"
> +  '';
> +
> +  # Many import errors.
> +  doCheck = false;

```sh
python3.9-textx> no Makefile or custom installCheckPhase, doing nothing
python3.9-textx> pythonCatchConflictsPhase
python3.9-textx> pythonRemoveBinBytecodePhase
python3.9-textx> pythonImportsCheckPhase
python3.9-textx> Executing pythonImportsCheckPhase
python3.9-textx> Check whether the following modules can be imported: textx
python3.9-textx> setuptoolsCheckPhase
python3.9-textx> Executing setuptoolsCheckPhase
python3.9-textx> running test
python3.9-textx> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
python3.9-textx> running egg_info
python3.9-textx> writing textX.egg-info/PKG-INFO
python3.9-textx> writing dependency_links to textX.egg-info/dependency_links.txt
python3.9-textx> writing entry points to textX.egg-info/entry_points.txt
python3.9-textx> writing requirements to textX.egg-info/requires.txt
python3.9-textx> writing top-level names to textX.egg-info/top_level.txt
python3.9-textx> reading manifest file 'textX.egg-info/SOURCES.txt'
python3.9-textx> adding license file 'LICENSE.txt'
python3.9-textx> adding license file 'AUTHORS.md'
python3.9-textx> running build_ext
python3.9-textx> six (unittest.loader._FailedTest) ... ERROR
python3.9-textx> const (unittest.loader._FailedTest) ... ERROR
python3.9-textx> generators (unittest.loader._FailedTest) ... ERROR
python3.9-textx> model_params (unittest.loader._FailedTest) ... ERROR
python3.9-textx> registration (unittest.loader._FailedTest) ... ERROR
python3.9-textx> cli (unittest.loader._FailedTest) ... ERROR
python3.9-textx> exceptions (unittest.loader._FailedTest) ... ERROR
python3.9-textx> export (unittest.loader._FailedTest) ... ERROR
python3.9-textx> lang (unittest.loader._FailedTest) ... ERROR
python3.9-textx> metamodel (unittest.loader._FailedTest) ... ERROR
python3.9-textx> model (unittest.loader._FailedTest) ... ERROR
python3.9-textx> scoping (unittest.loader._FailedTest) ... ERROR
python3.9-textx> ======================================================================
python3.9-textx> ERROR: six (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: six
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.six'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: const (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: const
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.const'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: generators (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: generators
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.generators'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: model_params (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: model_params
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.model_params'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: registration (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: registration
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.registration'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: cli (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: cli
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.cli'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: exceptions (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: exceptions
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.exceptions'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: export (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: export
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.export'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: lang (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: lang
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.lang'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: metamodel (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: metamodel
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.metamodel'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: model (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: model
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.model'
python3.9-textx> ======================================================================
python3.9-textx> ERROR: scoping (unittest.loader._FailedTest)
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> ImportError: Failed to import test module: scoping
python3.9-textx> Traceback (most recent call last):
python3.9-textx>   File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
python3.9-textx>     module = __import__(module_name)
python3.9-textx> ModuleNotFoundError: No module named 'textx.six.scoping'
python3.9-textx> ----------------------------------------------------------------------
python3.9-textx> Ran 12 tests in 0.003s
python3.9-textx> FAILED (errors=12)
python3.9-textx> Test failed: <unittest.runner.TextTestResult run=12 errors=12 failures=0>
python3.9-textx> error: Test failed: <unittest.runner.TextTestResult run=12 errors=12 failures=0>
```
