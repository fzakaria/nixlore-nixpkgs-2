From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python39Packages.ruamel-yaml-clib: normalise name, adopt
Date: Mon, 01 Nov 2021 22:40:37 +0000
Message-ID: <144160.patch.b592957ea148@nixpkgs.nixlore.dev>
In-Reply-To: <144160@nixpkgs.nixlore.dev>
References: <144160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144160/commits/b592957ea148b619abca944c8a2a772809f51416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruamel-yaml-clib/default.nix              | 28 +++++++++++++++++++
 .../python-modules/ruamel-yaml/0.16.nix       |  4 +--
 .../python-modules/ruamel-yaml/default.nix    |  4 +--
 .../ruamel_yaml_clib/default.nix              | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  3 +-
 6 files changed, 34 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/python-modules/ruamel-yaml-clib/default.nix
 delete mode 100644 pkgs/development/python-modules/ruamel_yaml_clib/default.nix

diff --git a/pkgs/development/python-modules/ruamel-yaml-clib/default.nix b/pkgs/development/python-modules/ruamel-yaml-clib/default.nix
new file mode 100644
index 000000000000..b12920fc7640
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-yaml-clib/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchhg
+}:
+
+buildPythonPackage rec {
+  pname = "ruamel-yaml-clib";
+  version = "0.2.4";
+
+  src = fetchhg {
+    url = "http://hg.code.sf.net/p/ruamel-yaml-clib/code";
+    rev = version;
+    sha256 = "sha256-HQZY1opUvVQdXUHmsZmcYX2vfgjKsl6xATmVIXjnBlc=";
+  };
+
+  # no tests
+  doCheck = false;
+
+  # circular depedency with ruamel-yaml
+  # pythonImportsCheck = [ "_ruamel_yaml" ];
+
+  meta = with lib; {
+    description = "YAML parser/emitter that supports roundtrip preservation of comments, seq/map flow style, and map key order";
+    homepage = "https://sourceforge.net/projects/ruamel-yaml-clib/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/development/python-modules/ruamel-yaml/0.16.nix b/pkgs/development/python-modules/ruamel-yaml/0.16.nix
index b5ca3fb6e78d..0d9b1b4a1637 100644
--- a/pkgs/development/python-modules/ruamel-yaml/0.16.nix
+++ b/pkgs/development/python-modules/ruamel-yaml/0.16.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , ruamel-base
 , ruamel-ordereddict
-, ruamel_yaml_clib ? null
+, ruamel-yaml-clib ? null
 , isPy27
 , isPyPy
 }:
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ ruamel-base ]
     ++ lib.optional isPy27 ruamel-ordereddict
-    ++ lib.optional (!isPyPy) ruamel_yaml_clib;
+    ++ lib.optional (!isPyPy) ruamel-yaml-clib;
 
   # causes namespace clash on py27
   dontUsePythonImportsCheck = isPy27;
diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
index 1d7773be0bf3..2a30bd95f968 100644
--- a/pkgs/development/python-modules/ruamel-yaml/default.nix
+++ b/pkgs/development/python-modules/ruamel-yaml/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , ruamel-base
-, ruamel_yaml_clib
+, ruamel-yaml-clib
 , isPyPy
 }:
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   propagatedBuildInputs = [ ruamel-base ]
-    ++ lib.optional (!isPyPy) ruamel_yaml_clib;
+    ++ lib.optional (!isPyPy) ruamel-yaml-clib;
 
   pythonImportsCheck = [ "ruamel.yaml" ];
 
diff --git a/pkgs/development/python-modules/ruamel_yaml_clib/default.nix b/pkgs/development/python-modules/ruamel_yaml_clib/default.nix
deleted file mode 100644
index c3d752bb55ef..000000000000
--- a/pkgs/development/python-modules/ruamel_yaml_clib/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchhg
-}:
-
-buildPythonPackage rec {
-  pname = "ruamel.yaml.clib";
-  version = "0.2.4";
-
-  src = fetchhg {
-    url = "http://hg.code.sf.net/p/ruamel-yaml-clib/code";
-    rev = version;
-    sha256 = "sha256-HQZY1opUvVQdXUHmsZmcYX2vfgjKsl6xATmVIXjnBlc=";
-  };
-
-  # no tests
-  doCheck = false;
-
-  # circular depedency with ruamel-yaml
-  # pythonImportsCheck = [ "_ruamel_yaml" ];
-
-  meta = with lib; {
-    description = "YAML parser/emitter that supports roundtrip preservation of comments, seq/map flow style, and map key order";
-    homepage = "https://sourceforge.net/projects/ruamel-yaml-clib/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8fdf532415e2..613593ecab75 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -81,6 +81,7 @@ mapAliases ({
   rotate-backups = throw "rotate-backups was removed in favor of the top-level rotate-backups"; # added 2021-07-01
   ruamel_base = ruamel-base; # added 2021-11-01
   ruamel_yaml = ruamel-yaml; # added 2021-11-01
+  ruamel_yaml_clib = ruamel-yaml-clib; # added 2021-11-01
   scikitlearn = scikit-learn; # added 2021-07-21
   selectors34 = throw "selectors34 has been removed: functionality provided by Python itself; archived by upstream."; # added 2021-06-10
   setuptools_scm = setuptools-scm; # added 2021-06-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce39b368af54..45f5b1f505f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8206,8 +8206,7 @@ in {
 
   ruamel-yaml = callPackage ../development/python-modules/ruamel-yaml { };
 
-  ruamel-yaml-clib = self.ruamel_yaml_clib;
-  ruamel_yaml_clib = callPackage ../development/python-modules/ruamel_yaml_clib { };
+  ruamel-yaml-clib = callPackage ../development/python-modules/ruamel-yaml-clib { };
 
   rubymarshal = callPackage ../development/python-modules/rubymarshal { };
 
