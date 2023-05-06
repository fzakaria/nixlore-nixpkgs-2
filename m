From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.openapi-python-client: init at 0.14.0
Date: Sat, 06 May 2023 17:22:34 +0000
Message-ID: <230370.patch.08e108bf1a1f@nixpkgs.nixlore.dev>
In-Reply-To: <230370@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370/commits/08e108bf1a1f711e84f9598b3f21a33513b4be46
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openapi-python-client/default.nix         | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/openapi-python-client/default.nix

diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
new file mode 100644
index 000000000000..5ebff40fe20f
--- /dev/null
+++ b/pkgs/development/python-modules/openapi-python-client/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  autoflake,
+  poetry-core,
+  pyyaml,
+  typer,
+  colorama,
+  httpx,
+  python-dateutil,
+  jinja2,
+  black,
+  pydantic,
+  isort,
+  shellingham,
+  pytest-mock,
+  pytestCheckHook,
+  openapi-python-client-integration-tests,
+}:
+
+buildPythonPackage rec {
+  pname = "openapi-python-client";
+  version = "0.14.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "openapi-generators";
+    repo = "openapi-python-client";
+    rev = "v${version}";
+    hash = "sha256-Etw0Iz5aAdu/K+WSmue9ux8qi0f/YKgZgVhqCbGVxE0=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    autoflake
+    black
+    isort
+    colorama
+    httpx
+    jinja2
+    pydantic
+    python-dateutil
+    pyyaml
+    shellingham
+    typer
+    openapi-python-client-integration-tests
+  ];
+
+  nativeCheckInputs = [
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  # Disabling these tests since they require network
+  disabledTests = [
+    "test_end_to_end"
+    "test_post_body_multipart"
+    "test_post_parameters_header"
+  ];
+
+  meta = {
+    changelog = "https://github.com/openapi-generators/openapi-python-client/blob/${src.rev}/CHANGELOG.md";
+    description = "Generate modern Python clients from OpenAPI";
+    homepage = "https://github.com/openapi-generators/openapi-python-client";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f44c40db5f7..355fafccdde2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7400,6 +7400,8 @@ self: super: with self; {
 
   openapi-core = callPackage ../development/python-modules/openapi-core { };
 
+  openapi-python-client = callPackage ../development/python-modules/openapi-python-client { };
+
   openapi-python-client-integration-tests = callPackage ../development/python-modules/openapi-python-client-integration-tests { };
 
   overly = callPackage ../development/python-modules/overly { };
