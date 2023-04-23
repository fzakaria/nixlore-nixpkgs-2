From: "Charles Baynham" <c.baynham@imperial.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.qasync: init at version 0.24.0
Date: Sun, 23 Apr 2023 16:55:05 +0000
Message-ID: <227839.patch.7a54f29d302a@nixpkgs.nixlore.dev>
In-Reply-To: <227839@nixpkgs.nixlore.dev>
References: <227839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227839/commits/7a54f29d302a500b6e85015b8ecd644833cadab1
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qasync/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/qasync/default.nix

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
new file mode 100644
index 000000000000..5afe1f6b10a3
--- /dev/null
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, diff-cover
+, pytest-mock
+, pytestCheckHook
+, pip
+, virtualenv
+}:
+
+buildPythonPackage rec {
+  pname = "qasync";
+  version = "0.24.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-brmQtp304VutiZ6oaNxGVyw/dTOXNWY7gd55sG8X65o=";
+  };
+
+  nativeBuildInputs = [  ];
+
+  propagatedBuildInput = [
+    pip
+  ];
+
+  nativeCheckInputs = [
+    diff-cover
+    pytest-mock
+    pytestCheckHook
+    virtualenv
+  ];
+
+  pythonImportsCheck = [
+    "qasync"
+  ];
+
+  meta = with lib; {
+    description = "qasync allows coroutines to be used in PyQt/PySide applications by providing an implementation of the PEP 3156 event-loop.";
+    homepage = "https://pypi.org/project/qasync/";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ charlesbaynham ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6af5c709edb..5b1aa9afb809 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9977,6 +9977,8 @@ self: super: with self; {
 
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
+  qasync = callPackage ../development/python-modules/qasync { };
+
   qcelemental = callPackage ../development/python-modules/qcelemental { };
 
   qcengine = callPackage ../development/python-modules/qcengine { };
