From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.looker-sdk: init at 23.2.0
Date: Sun, 01 Jan 2023 17:36:00 +0000
Message-ID: <208652.patch.26cdb3a0558e@nixpkgs.nixlore.dev>
In-Reply-To: <208652@nixpkgs.nixlore.dev>
References: <208652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208652/commits/26cdb3a0558e538a6f49c1c826994f5a1604590e
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/looker-sdk/default.nix     | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/looker-sdk/default.nix

diff --git a/pkgs/development/python-modules/looker-sdk/default.nix b/pkgs/development/python-modules/looker-sdk/default.nix
new file mode 100644
index 000000000000..cfc58764148e
--- /dev/null
+++ b/pkgs/development/python-modules/looker-sdk/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, attrs
+, cattrs
+, exceptiongroup
+, pillow
+, pytest-mock
+, pyyaml
+, requests
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "looker-sdk";
+  version = "23.2.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "looker-open-source";
+    repo = "sdk-codegen";
+    rev = "sdk-v${version}";
+    hash = "sha256-b34eH27hn3DdN3RwC+lz0dIxIRfIl5RnS9SfJnSP7NM=";
+  };
+  sourceRoot = "source/python";
+
+  propagatedBuildInputs = [
+    attrs
+    cattrs
+    exceptiongroup
+    requests
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "looker_sdk"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pillow
+    pytest-mock
+    pyyaml
+  ];
+
+  # disable tests that attempt to actually communicate with the api
+  disabledTestPaths = [
+    "tests/integration/test_methods.py"
+    "tests/integration/test_netrc.py"
+    "tests/rtl/test_api_methods.py"
+  ];
+
+  meta = with lib; {
+    description = "Looker REST API SDK for Python";
+    homepage = "https://github.com/looker-open-source/sdk-codegen/tree/main/python";
+    changelog = "https://github.com/looker-open-source/sdk-codegen/blob/main/python/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 561a634bd1cc..72a1d58fe623 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5670,6 +5670,8 @@ self: super: with self; {
 
   lomond = callPackage ../development/python-modules/lomond { };
 
+  looker-sdk = callPackage ../development/python-modules/looker-sdk { };
+
   loopy = callPackage ../development/python-modules/loopy { };
 
   losant-rest = callPackage ../development/python-modules/losant-rest { };
