From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strawberry-graphql: init at 0.125.0
Date: Mon, 15 Aug 2022 17:16:28 +0000
Message-ID: <185838.c1215418420@nixpkgs.nixlore.dev>
In-Reply-To: <185838@nixpkgs.nixlore.dev>
References: <185838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185838#issuecomment-1215418420
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed add checkPhase?
```diff
iff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index b403747bbc8..a7c0ba682bb 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -1,20 +1,21 @@
 { lib, buildPythonPackage, fetchFromGitHub, poetry, pythonOlder
 , click, backports_cached-property, graphql-core, pygments, python-dateutil, python-multipart, typing-extensions
 , aiohttp, asgiref, chalice, fastapi, flask, pydantic, sanic, starlette, uvicorn
+, pytestCheckHook, pytest-aiohttp, pytest-asyncio, pytest-benchmark, pytest-freezegun, pytest-mock, pytest-snapshot
 }:
@@ -26,6 +27,26 @@ buildPythonPackage rec {
     aiohttp asgiref chalice fastapi flask pydantic sanic starlette uvicorn
   ];

+  preCheck = ''
+    # Disable emoji and mymy tests
+    substituteInPlace pyproject.toml \
+      --replace '"-s --emoji --mypy-ini-file=mypy.ini --benchmark-disable"' '"-s --benchmark-disable"'
+    rm tests/conftest.py
+  '';
+
+  disabledTestPaths = [
+    "tests/django"
+    "tests/sanic"
+    "tests/mypy"
+    "tests/schema/extensions/test_datadog.py"
+    "tests/schema/extensions/test_imports.py"
+    "tests/schema/extensions/test_opentelemetry.py"
+  ];
+
+  checkInputs = [
+    pytestCheckHook pytest-aiohttp pytest-asyncio pytest-benchmark pytest-freezegun pytest-mock pytest-snapshot
+  ];
+
   pythonImportsCheck = [
     "strawberry"
   ];

```
Result:
```
python3.10-strawberry-graphql> =============================== warnings summary ===============================
python3.10-strawberry-graphql> ../../nix/store/xz8645jq7fkz3d7hrxd80854iscj6d8a-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/config/__init__.py:1252
python3.10-strawberry-graphql>   /nix/store/xz8645jq7fkz3d7hrxd80854iscj6d8a-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/config/__init__.py:1252: PytestConfigWarning: Unknown config option: DJANGO_SETTINGS_MODULE
python3.10-strawberry-graphql>     self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
python3.10-strawberry-graphql> ../../nix/store/hg6ijc3rnsfd7ybngpnibigfwyr3b3cn-python3.10-fastapi-0.79.0/lib/python3.10/site-packages/fastapi/__init__.py:7
python3.10-strawberry-graphql>   /nix/store/hg6ijc3rnsfd7ybngpnibigfwyr3b3cn-python3.10-fastapi-0.79.0/lib/python3.10/site-packages/fastapi/__init__.py:7: DeprecationWarning: ExceptionMiddleware is deprecated on `starlette.exceptions`. Import it from `starlette.middleware.exceptions` instead.
python3.10-strawberry-graphql>     from .applications import FastAPI as FastAPI
python3.10-strawberry-graphql> tests/test_auto.py:11
python3.10-strawberry-graphql>   /build/source/tests/test_auto.py:11: PytestCollectionWarning: cannot collect test class 'TestType' because it has a __init__ constructor (from: tests/test_auto.py)
python3.10-strawberry-graphql>     @strawberry.type
python3.10-strawberry-graphql> tests/test_dataloaders.py::test_works_when_created_in_a_different_loop
python3.10-strawberry-graphql>   tests/test_dataloaders.py:203: PytestWarning: The test <Function test_works_when_created_in_a_different_loop> is marked with '@pytest.mark.asyncio' but it is not an async function. Please remove asyncio marker. If the test is not marked explicitly, check for global markers applied via 'pytestmark'.
python3.10-strawberry-graphql>     def test_works_when_created_in_a_different_loop(mocker):
python3.10-strawberry-graphql> tests/benchmarks/test_execute.py::test_execute[25]
python3.10-strawberry-graphql>   tests/benchmarks/test_execute.py:13: PytestWarning: The test <Function test_execute[25]> is marked with '@pytest.mark.asyncio' but it is not an async function. Please remove asyncio marker. If the test is not marked explicitly, check for global markers applied via 'pytestmark'.
python3.10-strawberry-graphql>     @pytest.mark.asyncio
python3.10-strawberry-graphql> tests/benchmarks/test_execute.py::test_execute[100]
python3.10-strawberry-graphql>   tests/benchmarks/test_execute.py:13: PytestWarning: The test <Function test_execute[100]> is marked with '@pytest.mark.asyncio' but it is not an async function. Please remove asyncio marker. If the test is not marked explicitly, check for global markers applied via 'pytestmark'.
python3.10-strawberry-graphql>     @pytest.mark.asyncio
python3.10-strawberry-graphql> tests/benchmarks/test_execute.py::test_execute[250]
python3.10-strawberry-graphql>   tests/benchmarks/test_execute.py:13: PytestWarning: The test <Function test_execute[250]> is marked with '@pytest.mark.asyncio' but it is not an async function. Please remove asyncio marker. If the test is not marked explicitly, check for global markers applied via 'pytestmark'.
python3.10-strawberry-graphql>     @pytest.mark.asyncio
python3.10-strawberry-graphql> tests/experimental/pydantic/test_basic.py: 1 warning
python3.10-strawberry-graphql> tests/experimental/pydantic/schema/test_basic.py: 20 warnings
python3.10-strawberry-graphql>   /build/source/strawberry/experimental/pydantic/object_type.py:127: DeprecationWarning: `fields` is deprecated, use `auto` type annotations instead
python3.10-strawberry-graphql>     warnings.warn(
python3.10-strawberry-graphql> tests/experimental/pydantic/test_error_type.py::test_basic_error_type_fields
python3.10-strawberry-graphql>   /build/source/strawberry/experimental/pydantic/error_type.py:63: DeprecationWarning: `fields` is deprecated, use `auto` type annotations instead
python3.10-strawberry-graphql>     warnings.warn(
python3.10-strawberry-graphql> tests/fields/test_arguments.py::test_deprecated_unset
python3.10-strawberry-graphql>   /build/source/tests/fields/test_arguments.py:488: DeprecationWarning: `is_unset` is deprecated use `value is UNSET` instead
python3.10-strawberry-graphql>     assert is_unset(UNSET)
python3.10-strawberry-graphql> tests/fields/test_arguments.py::test_deprecated_unset
python3.10-strawberry-graphql>   /build/source/tests/fields/test_arguments.py:489: DeprecationWarning: `is_unset` is deprecated use `value is UNSET` instead
python3.10-strawberry-graphql>     assert not is_unset(None)
python3.10-strawberry-graphql> tests/fields/test_arguments.py::test_deprecated_unset
python3.10-strawberry-graphql>   /build/source/tests/fields/test_arguments.py:490: DeprecationWarning: `is_unset` is deprecated use `value is UNSET` instead
python3.10-strawberry-graphql>     assert not is_unset(False)
python3.10-strawberry-graphql> tests/fields/test_arguments.py::test_deprecated_unset
python3.10-strawberry-graphql>   /build/source/tests/fields/test_arguments.py:491: DeprecationWarning: `is_unset` is deprecated use `value is UNSET` instead
python3.10-strawberry-graphql>     assert not is_unset("hello world")
python3.10-strawberry-graphql> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.10-strawberry-graphql> ========== 1113 passed, 18 skipped, 8 xfailed, 33 warnings in 19.89s ===========
python3.10-strawberry-graphql> Finished executing pytestCheckPhase
python3.10-strawberry-graphql> pytestcachePhase
python3.10-strawberry-graphql> pytestRemoveBytecodePhase

```
