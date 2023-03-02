From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python310Packages.pmw: Normalize attribute, pname, dirname
Date: Thu, 02 Mar 2023 13:34:36 +0000
Message-ID: <219173.patch.d1fb8a3019bd@nixpkgs.nixlore.dev>
In-Reply-To: <219173@nixpkgs.nixlore.dev>
References: <219173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219173/commits/d1fb8a3019bdc7f1473f7aa06256e71215aecbf8
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/Pmw/default.nix            | 23 ------------------
 .../python-modules/pmw/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 25 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/Pmw/default.nix
 create mode 100644 pkgs/development/python-modules/pmw/default.nix

diff --git a/pkgs/development/python-modules/Pmw/default.nix b/pkgs/development/python-modules/Pmw/default.nix
deleted file mode 100644
index f88346d66489..000000000000
--- a/pkgs/development/python-modules/Pmw/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib , buildPythonPackage , fetchPypi, tkinter }:
-
-buildPythonPackage rec {
-  pname = "Pmw";
-  version = "2.1.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-lIQSRXz8zwx3XdCOCRP7APkIlqM8eXN9VxxzEq6vVcY=";
-  };
-
-  propagatedBuildInputs = [ tkinter ];
-
-  # Disable tests due to their xserver requirement
-  doCheck = false;
-
-  meta = {
-    description = "A toolkit for building high-level compound widgets in Python using the Tkinter module";
-    homepage = "https://pmw.sourceforge.net/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mounium ];
-  };
-}
diff --git a/pkgs/development/python-modules/pmw/default.nix b/pkgs/development/python-modules/pmw/default.nix
new file mode 100644
index 000000000000..ec120848a8c2
--- /dev/null
+++ b/pkgs/development/python-modules/pmw/default.nix
@@ -0,0 +1,24 @@
+{ lib , buildPythonPackage , fetchPypi, tkinter }:
+
+buildPythonPackage rec {
+  pname = "pmw";
+  version = "2.1.1";
+
+  src = fetchPypi {
+    pname = "Pmw";
+    inherit version;
+    sha256 = "sha256-lIQSRXz8zwx3XdCOCRP7APkIlqM8eXN9VxxzEq6vVcY=";
+  };
+
+  propagatedBuildInputs = [ tkinter ];
+
+  # Disable tests due to their xserver requirement
+  doCheck = false;
+
+  meta = {
+    description = "A toolkit for building high-level compound widgets in Python using the Tkinter module";
+    homepage = "https://pmw.sourceforge.net/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mounium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da0088642c14..418b8d12a851 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7445,7 +7445,7 @@ self: super: with self; {
 
   plyvel = callPackage ../development/python-modules/plyvel { };
 
-  Pmw = callPackage ../development/python-modules/Pmw { };
+  pmw = callPackage ../development/python-modules/pmw { };
 
   pocket = callPackage ../development/python-modules/pocket { };
 
