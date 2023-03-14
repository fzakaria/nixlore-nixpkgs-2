From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python310Packages.aiooss2: init at 0.2.5
Date: Tue, 14 Mar 2023 08:50:22 +0000
Message-ID: <221132.patch.2fb1be6b1e1d@nixpkgs.nixlore.dev>
In-Reply-To: <221132@nixpkgs.nixlore.dev>
References: <221132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221132/commits/2fb1be6b1e1d16b77432ef4c8403fa9090934233
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiooss2/default.nix        | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiooss2/default.nix

diff --git a/pkgs/development/python-modules/aiooss2/default.nix b/pkgs/development/python-modules/aiooss2/default.nix
new file mode 100644
index 000000000000..e1f5758377e1
--- /dev/null
+++ b/pkgs/development/python-modules/aiooss2/default.nix
@@ -0,0 +1,74 @@
+{ lib
+, aiohttp
+, buildPythonPackage
+, fetchFromGitHub
+, oss2
+, pytest-asyncio
+, pytest-mock
+, pytestCheckHook
+, pythonOlder
+, pythonRelaxDepsHook
+, requests
+, setuptools
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "aiooss2";
+  version = "0.2.5";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "karajan1001";
+    repo = "aiooss2";
+    rev = "refs/tags/${version}";
+    hash = "sha256-NYr8i5OAYRaRnDkNmnw1IWXnSp7HAovNaSV79xcwyHo=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  pythonRelaxDeps = [
+    "aiohttp"
+    "oss2"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    aiohttp
+    oss2
+  ];
+
+  nativeCheckInputs = [
+    pytest-mock
+    pytest-asyncio
+    pytestCheckHook
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "aiooss2"
+  ];
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/func/test_bucket.py"
+    "tests/func/test_object.py"
+    "tests/func/test_resumable.py"
+    "tests/unit/test_adapter.py"
+  ];
+
+  meta = with lib; {
+    description = "Library for aliyun OSS (Object Storage Service)";
+    homepage = "https://github.com/karajan1001/aiooss2";
+    changelog = "https://github.com/karajan1001/aiooss2/blob/${version}/CHANGES.txt";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7d7bc0412d94..cd53c300c42a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -284,6 +284,8 @@ self: super: with self; {
 
   aioopenssl = callPackage ../development/python-modules/aioopenssl { };
 
+  aiooss2 = callPackage ../development/python-modules/aiooss2 { };
+
   aiopg = callPackage ../development/python-modules/aiopg { };
 
   aioprocessing = callPackage ../development/python-modules/aioprocessing { };
