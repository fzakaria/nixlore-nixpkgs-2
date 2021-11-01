From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python39Packages.ruamel-ordereddict: normalise name, adopt
Date: Mon, 01 Nov 2021 22:40:35 +0000
Message-ID: <144160.patch.e91d4957d0b5@nixpkgs.nixlore.dev>
In-Reply-To: <144160@nixpkgs.nixlore.dev>
References: <144160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144160/commits/e91d4957d0b58f46761d8b1d4d245cdc14c1e34a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruamel-ordereddict/default.nix            | 25 +++++++++++++++++++
 .../ruamel_ordereddict/default.nix            | 24 ------------------
 .../python-modules/ruamel_yaml/0.16.nix       |  4 +--
 pkgs/top-level/python2-packages.nix           |  3 +--
 4 files changed, 28 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/ruamel-ordereddict/default.nix
 delete mode 100644 pkgs/development/python-modules/ruamel_ordereddict/default.nix

diff --git a/pkgs/development/python-modules/ruamel-ordereddict/default.nix b/pkgs/development/python-modules/ruamel-ordereddict/default.nix
new file mode 100644
index 000000000000..987680ad596f
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-ordereddict/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, isPyPy
+}:
+
+buildPythonPackage rec {
+  pname = "ruamel-ordereddict";
+  version = "0.4.15";
+  disabled = isPy3k || isPyPy;
+
+  src = fetchPypi {
+    pname = "ruamel.ordereddict";
+    inherit version;
+    sha256 = "d7d9cf8b11e7662deb460260cf062980cd84b87a1d0457132060ab9d44e0a5f4";
+  };
+
+  meta = with lib; {
+    description = "A version of dict that keeps keys in insertion resp. sorted order";
+    homepage = "https://sourceforge.net/projects/ruamel-ordereddict/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/development/python-modules/ruamel_ordereddict/default.nix b/pkgs/development/python-modules/ruamel_ordereddict/default.nix
deleted file mode 100644
index 98c36221dcd5..000000000000
--- a/pkgs/development/python-modules/ruamel_ordereddict/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, isPy3k
-, isPyPy
-}:
-
-buildPythonPackage rec {
-  pname = "ruamel.ordereddict";
-  version = "0.4.15";
-  disabled = isPy3k || isPyPy;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "d7d9cf8b11e7662deb460260cf062980cd84b87a1d0457132060ab9d44e0a5f4";
-  };
-
-  meta = with lib; {
-    description = "A version of dict that keeps keys in insertion resp. sorted order";
-    homepage = "https://sourceforge.net/projects/ruamel-ordereddict/";
-    license = licenses.mit;
-  };
-
-}
diff --git a/pkgs/development/python-modules/ruamel_yaml/0.16.nix b/pkgs/development/python-modules/ruamel_yaml/0.16.nix
index f2d68f519e4b..c7ac112f3a2c 100644
--- a/pkgs/development/python-modules/ruamel_yaml/0.16.nix
+++ b/pkgs/development/python-modules/ruamel_yaml/0.16.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , ruamel-base
-, ruamel_ordereddict
+, ruamel-ordereddict
 , ruamel_yaml_clib ? null
 , isPy27
 , isPyPy
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   propagatedBuildInputs = [ ruamel-base ]
-    ++ lib.optional isPy27 ruamel_ordereddict
+    ++ lib.optional isPy27 ruamel-ordereddict
     ++ lib.optional (!isPyPy) ruamel_yaml_clib;
 
   # causes namespace clash on py27
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 927827b66e50..781fdff6dc9c 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -528,8 +528,7 @@ with self; with super; {
 
   robotframework-ride = callPackage ../development/python-modules/robotframework-ride { };
 
-  ruamel-ordereddict = self.ruamel_ordereddict;
-  ruamel_ordereddict = callPackage ../development/python-modules/ruamel_ordereddict { };
+  ruamel-ordereddict = callPackage ../development/python-modules/ruamel-ordereddict { };
 
   ruamel_yaml = self.ruamel-yaml;
   ruamel-yaml = callPackage ../development/python-modules/ruamel_yaml/0.16.nix { };
