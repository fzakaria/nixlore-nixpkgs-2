From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.prefect: init at 2.14.13
Date: Wed, 11 Oct 2023 18:01:12 +0000
Message-ID: <260496.patch.2f84bc429aa4@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496/commits/2f84bc429aa48d4c65ff4992750b472fd2c20d1b
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prefect/default.nix        | 187 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 189 insertions(+)
 create mode 100644 pkgs/development/python-modules/prefect/default.nix

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
new file mode 100644
index 000000000000..9609cd9a053b
--- /dev/null
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -0,0 +1,187 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+# build-system
+, setuptools-scm
+
+# dependencies
+, aiosqlite
+, alembic
+, anyio
+, apprise
+, asgi-lifespan
+, asyncpg
+, click
+, cloudpickle
+, coolname
+, croniter
+, cryptography
+, dateparser
+, docker
+, fsspec
+, graphviz
+, griffe
+, httpcore
+, httpx
+, jinja2
+, jsonpatch
+, jsonschema
+, kubernetes
+, orjson
+, packaging
+, pathspec
+, pendulum
+, pydantic
+, python-slugify
+, pytz
+, pyyaml
+, readchar
+, rich
+, ruamel-yaml
+, sqlalchemy
+, starlette
+, toml
+, typer
+, uvicorn
+, websockets
+, setuptools
+
+# tests
+, pytestCheckHook
+, pytest-asyncio
+, pytest-cov
+, pytest-benchmark
+, pytest-env
+, pytest-timeout
+, pytest-xdist
+, flaky
+, pillow
+, respx
+}:
+
+buildPythonPackage rec {
+  pname = "prefect";
+  version = "2.14.13";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-DOuN8FqE3pndxBJw/POEwoqsHS60i/pULvm98bIIkpc";
+  };
+
+  # can be removed once prefect updates for latest anyio
+  prePatch = ''
+    substituteInPlace src/prefect/engine.py tests/test_context.py \
+      --replace "from anyio import start_blocking_portal" "from anyio.from_thread import start_blocking_portal"
+    substituteInPlace src/prefect/utilities/asyncutils.py \
+      --replace "anyio.start_blocking_portal" "anyio.from_thread.start_blocking_portal"
+    substituteInPlace src/prefect/cli/server.py src/prefect/cli/dev.py \
+      --replace 'server_env = os.environ.copy()' 'server_env = os.environ.copy(); import sys; server_env["PYTHONPATH"] = ":".join(sys.path)'
+  '';
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    aiosqlite
+    alembic
+    anyio
+    apprise
+    asgi-lifespan
+    asyncpg
+    click
+    cloudpickle
+    coolname
+    croniter
+    cryptography
+    dateparser
+    docker
+    fsspec
+    graphviz
+    griffe
+    httpcore
+    httpx
+    jinja2
+    jsonpatch
+    jsonschema
+    kubernetes
+    orjson
+    packaging
+    pathspec
+    pendulum
+    pydantic
+    python-slugify
+    pytz
+    pyyaml
+    readchar
+    rich
+    ruamel-yaml
+    sqlalchemy
+    starlette
+    toml
+    typer
+    uvicorn
+    websockets
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov
+    pytest-benchmark
+    pytest-env
+    pytest-timeout
+    pytest-xdist
+    flaky
+    pillow
+    respx
+  ];
+
+  preCheck = "export HOME=$(mktemp -d)";
+
+  # Disabled various tests that fail in nix.
+  # Open to contributions to enable more
+  disabledTestPaths = [
+    "tests/test_artifacts.py"
+    "tests/test_deployments.py"
+    "tests/test_engine.py"
+    "tests/test_filesystems.py"
+    "tests/test_flows.py"
+    "tests/test_futures.py"
+    "tests/test_log_prints.py"
+    "tests/test_logging.py"
+    "tests/test_states.py"
+    "tests/test_task_runners.py"
+    "tests/test_tasks.py"
+  ];
+
+  disabledTests = [
+    "test_put_directory_tree"
+    "test_write_outside_of_basepath"
+    "test_write_outside_of_basepath_subpath"
+    "test_put_directory_put_file_count"
+    "test_subprocess_errors_are_surfaced"
+    "test_put_directory_flat"
+    "test_flow_run_context"
+    "test_task_run_context"
+    "test_get"
+    "test_variables_work_in_sync_flows"
+    "test_get_async"
+    "test_variables_work_in_async_flows"
+  ];
+
+  pythonImportsCheck = [
+    "prefect"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/PrefectHQ/prefect/releases/tag/${version}";
+    description = "An orchestrator for data-intensive workflows.";
+    homepage = "https://github.com/PrefectHQ/prefect";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nviets ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf6491c0e44e..a28d67406686 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9750,6 +9750,8 @@ self: super: with self; {
 
   precis-i18n = callPackage ../development/python-modules/precis-i18n { };
 
+  prefect = callPackage ../development/python-modules/prefect { };
+
   prefixed = callPackage ../development/python-modules/prefixed { };
 
   pre-commit-hooks = callPackage ../development/python-modules/pre-commit-hooks { };
