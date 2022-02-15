From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.expecttest: init at 0.1.3
Date: Tue, 15 Feb 2022 18:37:56 +0000
Message-ID: <160197.patch.da2b767621fd@nixpkgs.nixlore.dev>
In-Reply-To: <160197@nixpkgs.nixlore.dev>
References: <160197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160197/commits/da2b767621fd538881e130d12ecdfdd3195727a3
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/expecttest/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/expecttest/default.nix

diff --git a/pkgs/development/python-modules/expecttest/default.nix b/pkgs/development/python-modules/expecttest/default.nix
new file mode 100644
index 000000000000..921dfebd7b52
--- /dev/null
+++ b/pkgs/development/python-modules/expecttest/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# Native build inputs
+, poetry-core
+
+# Check inputs
+, pytestCheckHook
+, hypothesis
+}:
+
+buildPythonPackage rec {
+  pname = "expecttest";
+  version = "0.1.3";
+  format = "pyproject";
+
+  # Pypi doesn't contain the test, so fetch from GitHub
+  src = fetchFromGitHub {
+    owner = "ezyang";
+    repo = "expecttest";
+    rev = "1450e7fc26d5a55a2efb8cca93b0f193a259d8e1";
+    sha256 = "sha256:07dgbkjiwxi0jvmrgglyrfxk3jqvmnv66fmd05f72zwvaiafjag4";
+  };
+
+  nativeBuildInputs = [ poetry-core ];
+
+  checkInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
+
+  pytestFlagsArray = [
+    "test_expecttest.py"
+  ];
+
+  pythonImportsCheck = [ "expecttest" ];
+
+  meta = with lib; {
+    description = "Module which implements expect tests";
+    homepage = "https://github.com/ezyang/expecttest";
+    license = licenses.mit;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 989fcc901e5b..180b6f8136e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2689,6 +2689,8 @@ in {
 
   expects = callPackage ../development/python-modules/expects { };
 
+  expecttest = callPackage ../development/python-modules/expecttest { };
+
   expiringdict = callPackage ../development/python-modules/expiringdict { };
 
   explorerscript = callPackage ../development/python-modules/explorerscript { };
