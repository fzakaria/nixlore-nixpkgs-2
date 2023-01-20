From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.solidpython: init at 1.1.3
Date: Fri, 20 Jan 2023 21:38:59 +0000
Message-ID: <211829.patch.37ca6fa26517@nixpkgs.nixlore.dev>
In-Reply-To: <211829@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829/commits/37ca6fa26517370829ed394d758292a53e8bd313
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/solidpython/default.nix    | 50 +++++++++++++++++++
 .../solidpython/unittest-setup.patch          | 22 ++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/solidpython/default.nix
 create mode 100644 pkgs/development/python-modules/solidpython/unittest-setup.patch

diff --git a/pkgs/development/python-modules/solidpython/default.nix b/pkgs/development/python-modules/solidpython/default.nix
new file mode 100644
index 000000000000..efe1b672b875
--- /dev/null
+++ b/pkgs/development/python-modules/solidpython/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, pythonRelaxDepsHook
+, unittestCheckHook
+, fetchPypi
+, poetry-core
+
+, euclid3
+, ply
+, prettytable
+, pypng
+, wcwidth
+}:
+
+buildPythonPackage rec {
+  pname = "solidpython";
+  version = "1.1.3";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-GgH5msqAL9oKjyBX29mnvy7XsB4iX69UmPk7M3vEEsg=";
+  };
+
+  propagatedBuildInputs = [ prettytable euclid3 pypng ply wcwidth ];
+
+  nativeBuildInputs = [ poetry-core pythonRelaxDepsHook ];
+  pythonRelaxDeps = [ "PrettyTable" "pypng" ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
+  patches = [
+    # Always run creation of dynamic test cases during module loading (allows using unittestCheckHook)
+    ./unittest-setup.patch
+  ];
+
+  pythonImportsCheck = [ "solid" ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = with lib; {
+    description = "Python interface to the OpenSCAD declarative geometry language";
+    homepage = "https://github.com/SolidCode/SolidPython";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ tmarkus ];
+  };
+}
diff --git a/pkgs/development/python-modules/solidpython/unittest-setup.patch b/pkgs/development/python-modules/solidpython/unittest-setup.patch
new file mode 100644
index 000000000000..3151e6486880
--- /dev/null
+++ b/pkgs/development/python-modules/solidpython/unittest-setup.patch
@@ -0,0 +1,22 @@
+--- solidpython-old/solid/test/test_solidpython.py	2023-04-03 13:37:46.615009659 +0200
++++ solidpython-new/solid/test/test_solidpython.py	2023-04-03 13:38:26.868154089 +0200
+@@ -533,7 +532,7 @@
+         test_name = f"test_{test_dict['name']}"
+         setattr(TestSolidPython, test_name, test)
+ 
++generate_cases_from_templates()
+ 
+ if __name__ == '__main__':
+-    generate_cases_from_templates()
+     unittest.main()
+--- solidpython-old/solid/test/test_utils.py	2023-04-03 13:37:46.616009662 +0200
++++ solidpython-new/solid/test/test_utils.py	2023-04-03 13:46:32.689897204 +0200
+@@ -194,7 +194,7 @@
+         test = test_generator_no_scad(func, args, expected)
+         setattr(TestSPUtils, test_name, test)
+ 
++create_tests()
+ 
+ if __name__ == '__main__':
+-    create_tests()
+     unittest.main()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da41980b5a53..4fa3f73cc044 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10977,6 +10977,8 @@ self: super: with self; {
 
   solax = callPackage ../development/python-modules/solax { };
 
+  solidpython = callPackage ../development/python-modules/solidpython { };
+
   solc-select = callPackage ../development/python-modules/solc-select { };
 
   solo-python = disabledIf (!pythonAtLeast "3.6") (callPackage ../development/python-modules/solo-python { });
