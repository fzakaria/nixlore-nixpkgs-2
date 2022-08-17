From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mando: init at 0.6.4
Date: Wed, 17 Aug 2022 18:33:52 +0000
Message-ID: <187154.patch.834fcc956de7@nixpkgs.nixlore.dev>
In-Reply-To: <187154@nixpkgs.nixlore.dev>
References: <187154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187154/commits/834fcc956de7a52cb8b4cad935662e2eb32f53af
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mando/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/mando/default.nix

diff --git a/pkgs/development/python-modules/mando/default.nix b/pkgs/development/python-modules/mando/default.nix
new file mode 100644
index 000000000000..e1b3893cebe7
--- /dev/null
+++ b/pkgs/development/python-modules/mando/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, six
+}:
+
+buildPythonPackage {
+  pname = "mando";
+  version = "0.6.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rubik";
+    repo = "mando";
+
+    # this rev contains a fix for newer versions of python (3.8+), but is still tagged 0.6.4
+    rev = "460c2ed296f04530a84d39c1e547b143f11b7580";
+    sha256 = "sha256-Ge73kNrE5PeiFKy1lxOC3OS/0b5HWfGz95ZuLcMJCkI=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # these tests are disabled since they are only docstring tests and appear to be broken upstream
+  disabledTests = [
+    "test_google_docstring_help"
+    "test_numpy_docstring_help"
+  ];
+
+  propagatedBuildInputs = [ six ];
+
+  pythonImportsCheck = [
+    "mando"
+  ];
+
+  meta = with lib; {
+    description = "Create Python CLI apps with little to no effort at all";
+    homepage = "https://mando.readthedocs.org/";
+    changelog = "https://github.com/rubik/mando/blob/master/CHANGELOG";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8c5b329e45f..0871b3fc05f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5623,6 +5623,8 @@ self: super: with self; {
 
   managesieve = callPackage ../development/python-modules/managesieve { };
 
+  mando = callPackage ../development/python-modules/mando { };
+
   manhole = callPackage ../development/python-modules/manhole { };
 
   manimpango = callPackage ../development/python-modules/manimpango {
