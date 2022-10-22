From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.contextlib-chdir: init at 1.0.2
Date: Sat, 22 Oct 2022 23:02:16 +0000
Message-ID: <197288.patch.79c0fbbd34f2@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/79c0fbbd34f234e5303108de7d40d5ac2311f7cd
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../contextlib-chdir/default.nix              | 35 +++++++++++++++++++
 .../contextlib-chdir/setup-no-packages.patch  | 24 +++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/contextlib-chdir/default.nix
 create mode 100644 pkgs/development/python-modules/contextlib-chdir/setup-no-packages.patch

diff --git a/pkgs/development/python-modules/contextlib-chdir/default.nix b/pkgs/development/python-modules/contextlib-chdir/default.nix
new file mode 100644
index 000000000000..2decd3b7d3ec
--- /dev/null
+++ b/pkgs/development/python-modules/contextlib-chdir/default.nix
@@ -0,0 +1,35 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, setuptools
+}:
+
+let
+  contextlib-chdir = buildPythonPackage rec {
+    pname = "contextlib-chdir";
+    version = "1.0.2";
+    format = "pyproject";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-WEBqcdsAZH/Mz8flLp4E5E0p6s8wQA58C6OxXwnV8/o=";
+    };
+
+    patches = [
+      ./setup-no-packages.patch
+    ];
+
+    meta = with lib; {
+      description = "Backport of contextlib.chdir stdlib class added in Python3.11";
+      license = licenses.bsd3;
+      maintainers = with maintainers; [ ppentchev ];
+    };
+
+    propagatedBuildInputs = [
+      setuptools
+    ];
+
+    pythonImportsCheck = [ "contextlib_chdir" ];
+  };
+in
+contextlib-chdir
diff --git a/pkgs/development/python-modules/contextlib-chdir/setup-no-packages.patch b/pkgs/development/python-modules/contextlib-chdir/setup-no-packages.patch
new file mode 100644
index 000000000000..58fae0b06cb6
--- /dev/null
+++ b/pkgs/development/python-modules/contextlib-chdir/setup-no-packages.patch
@@ -0,0 +1,24 @@
+Description: Do not declare any packages in the setup metadata
+Author: Peter Pentchev <pp@storpool.com>
+Last-Update: 2023-03-10
+
+--- a/setup.py
++++ b/setup.py
+@@ -32,7 +32,7 @@
+                       '.git/refs/remotes/origin/*']}
+ 
+ modules = \
+-['py']
++['contextlib_chdir']
+ setup_kwargs = {
+     'name': 'contextlib-chdir',
+     'version': '1.0.2',
+@@ -43,8 +43,6 @@
+     'maintainer': 'None',
+     'maintainer_email': 'None',
+     'url': 'None',
+-    'packages': packages,
+-    'package_data': package_data,
+     'py_modules': modules,
+     'python_requires': '>=3.6,<4.0',
+ }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f81ab3d814b..181c720a7aaa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2065,6 +2065,8 @@ self: super: with self; {
 
   contextlib2 = callPackage ../development/python-modules/contextlib2 { };
 
+  contextlib-chdir = callPackage ../development/python-modules/contextlib-chdir { };
+
   contexttimer = callPackage ../development/python-modules/contexttimer { };
 
   contourpy = callPackage ../development/python-modules/contourpy { };
