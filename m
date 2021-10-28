From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python39Packages.dogpile-core: normalise name
Date: Thu, 28 Oct 2021 09:07:30 +0000
Message-ID: <143336.patch.a0dba13edeb1@nixpkgs.nixlore.dev>
In-Reply-To: <143336@nixpkgs.nixlore.dev>
References: <143336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143336/commits/a0dba13edeb10264ba664ea282d91f27f91ed033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dogpile-core/default.nix   | 23 +++++++++++++++++++
 .../python-modules/dogpile.core/default.nix   | 19 ---------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 24 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/python-modules/dogpile-core/default.nix
 delete mode 100644 pkgs/development/python-modules/dogpile.core/default.nix

diff --git a/pkgs/development/python-modules/dogpile-core/default.nix b/pkgs/development/python-modules/dogpile-core/default.nix
new file mode 100644
index 000000000000..32a1f59e9270
--- /dev/null
+++ b/pkgs/development/python-modules/dogpile-core/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "dogpile-core";
+  version = "0.4.1";
+
+  src = fetchPypi {
+    pname = "dogpile.core";
+    inherit version;
+    sha256 = "0xpdvg4kr1isfkrh1rfsh7za4q5a5s6l2kf9wpvndbwf3aqjyrdy";
+  };
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dogpile.core" ];
+
+  meta = with lib; {
+    description = "A 'dogpile' lock, typically used as a component of a larger caching solution";
+    homepage = "https://bitbucket.org/zzzeek/dogpile.core";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/dogpile.core/default.nix b/pkgs/development/python-modules/dogpile.core/default.nix
deleted file mode 100644
index 8ef37282250d..000000000000
--- a/pkgs/development/python-modules/dogpile.core/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "dogpile.core";
-  version = "0.4.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0xpdvg4kr1isfkrh1rfsh7za4q5a5s6l2kf9wpvndbwf3aqjyrdy";
-  };
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A 'dogpile' lock, typically used as a component of a larger caching solution";
-    homepage = "https://bitbucket.org/zzzeek/dogpile.core";
-    license = licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b25cc0339c4a..22ad1d220a72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2257,7 +2257,7 @@ in {
 
   dogpile-cache = callPackage ../development/python-modules/dogpile-cache { };
 
-  dogpile_core = callPackage ../development/python-modules/dogpile.core { };
+  dogpile-core = callPackage ../development/python-modules/dogpile-core { };
 
   dogtail = callPackage ../development/python-modules/dogtail { };
 
