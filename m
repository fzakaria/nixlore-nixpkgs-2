From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pydantic: 1.10.9 -> 2.0.3
Date: Thu, 20 Jul 2023 20:06:48 +0000
Message-ID: <244564.patch.250768e7f76e@nixpkgs.nixlore.dev>
In-Reply-To: <244564@nixpkgs.nixlore.dev>
References: <244564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244564/commits/250768e7f76e24ca11f678d9d3bab96ab2735b07
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dirty-equals/default.nix   |  9 ++-
 .../pydantic/01-remove-benchmark-flags.patch  | 17 +++++
 .../python-modules/pydantic/default.nix       | 73 +++++++++++++++++++
 3 files changed, 97 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/pydantic/01-remove-benchmark-flags.patch
 create mode 100644 pkgs/development/python-modules/pydantic/default.nix

diff --git a/pkgs/development/python-modules/dirty-equals/default.nix b/pkgs/development/python-modules/dirty-equals/default.nix
index a7195fcee166..a8ac3053e49a 100644
--- a/pkgs/development/python-modules/dirty-equals/default.nix
+++ b/pkgs/development/python-modules/dirty-equals/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , hatchling
-, pydantic
 , pytest-examples
 , pytestCheckHook
 , pythonOlder
@@ -32,7 +31,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pydantic
+    # pydantic - circular
     pytest-examples
     pytestCheckHook
   ];
@@ -41,6 +40,12 @@ buildPythonPackage rec {
     "dirty_equals"
   ];
 
+  disabledTestPaths = [
+    # require pydantic
+    "tests/test_other.py"
+    "tests/test_docs.py"
+  ];
+
   meta = with lib; {
     description = "Module for doing dirty (but extremely useful) things with equals";
     homepage = "https://github.com/samuelcolvin/dirty-equals";
diff --git a/pkgs/development/python-modules/pydantic/01-remove-benchmark-flags.patch b/pkgs/development/python-modules/pydantic/01-remove-benchmark-flags.patch
new file mode 100644
index 000000000000..f618d503b6d6
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic/01-remove-benchmark-flags.patch
@@ -0,0 +1,17 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 2a967063..e51388d5 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -153,12 +153,6 @@ filterwarnings = [
+     # Work around https://github.com/pytest-dev/pytest/issues/10977 for Python 3.12
+     'ignore:(ast\.Str|ast\.NameConstant|ast\.Num|Attribute s) is deprecated and will be removed.*:DeprecationWarning:',
+ ]
+-addopts = [
+-    '--benchmark-columns', 'min,mean,stddev,outliers,rounds,iterations',
+-    '--benchmark-group-by', 'group',
+-    '--benchmark-warmup', 'on',
+-    '--benchmark-disable',  # this is enable by `make benchmark` when you actually want to run benchmarks
+-]
+ 
+ # configuring https://github.com/pydantic/hooky
+ [tool.hooky]
diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
new file mode 100644
index 000000000000..3e0368a052da
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  callPackage,
+  hatch-fancy-pypi-readme,
+  hatchling,
+  annotated-types,
+  pydantic-core,
+  typing-extensions,
+  email-validator,
+  pythonOlder,
+  pytestCheckHook,
+  dirty-equals,
+  pytest-examples,
+  pytest-mock,
+  faker,
+}:
+buildPythonPackage rec {
+  pname = "pydantic";
+  version = "2.0.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "pydantic";
+    rev = "v${version}";
+    hash = "sha256-Nx6Jmx9UqpvG3gMWOarVG6Luxgmt3ToUbmDbGQTHQto=";
+  };
+
+  patches = [
+    ./01-remove-benchmark-flags.patch
+  ];
+
+  nativeBuildInputs = [
+    hatch-fancy-pypi-readme
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    annotated-types
+    pydantic-core
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    email = [
+      email-validator
+    ];
+  };
+
+  pythonImportsCheck = [ "pydantic" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    dirty-equals
+    pytest-mock
+    pytest-examples
+    faker
+  ];
+
+  disabledTestPaths = [
+    "tests/benchmarks"
+  ];
+
+  meta = with lib; {
+    description = "Data validation using Python type hints";
+    homepage = "https://github.com/pydantic/pydantic";
+    changelog = "https://github.com/pydantic/pydantic/blob/v${version}/HISTORY.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wd15 ];
+  };
+}
