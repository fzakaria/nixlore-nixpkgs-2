From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lit: move to python-modules
Date: Fri, 21 Apr 2023 09:50:55 +0000
Message-ID: <227420.patch.608908ed7a44@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420/commits/608908ed7a44d8c4bebdd95832b6bdb27d10ab92
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/klee/default.nix            |  2 +-
 .../python-modules/lit/default.nix            | 32 +++++++++++++++++++
 pkgs/development/tools/misc/lit/default.nix   | 28 ----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 5 files changed, 36 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/python-modules/lit/default.nix
 delete mode 100644 pkgs/development/tools/misc/lit/default.nix

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index 898e344f2a45..a82d9c51e3be 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -75,7 +75,7 @@ in stdenv.mkDerivation rec {
     # Should appear BEFORE lit, since lit passes through python rather
     # than the python environment we make.
     kleePython
-    (lit.override { python3 = kleePython; })
+    (lit.override { python = kleePython; })
   ];
 
   cmakeFlags = let
diff --git a/pkgs/development/python-modules/lit/default.nix b/pkgs/development/python-modules/lit/default.nix
new file mode 100644
index 000000000000..b4dee1e20b55
--- /dev/null
+++ b/pkgs/development/python-modules/lit/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "lit";
+  version = "15.0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-S06OQfDmDyutls21HxyQ016ku3FTTsDOP8Di67d9f+k=";
+  };
+
+  passthru = {
+    inherit python;
+  };
+
+  # Non-standard test suite. Needs custom checkPhase.
+  # Needs LLVM's `FileCheck` and `not`: `$out/bin/lit tests`
+  # There should be `llvmPackages.lit` since older LLVM versions may
+  # have the possibility of not correctly interfacing with newer lit versions
+  doCheck = false;
+
+  meta = {
+    description = "Portable tool for executing LLVM and Clang style test suites";
+    homepage = "http://llvm.org/docs/CommandGuide/lit.html";
+    license = lib.licenses.ncsa;
+    maintainers = with lib.maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/development/tools/misc/lit/default.nix b/pkgs/development/tools/misc/lit/default.nix
deleted file mode 100644
index 5a255df46806..000000000000
--- a/pkgs/development/tools/misc/lit/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, python3 }:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "lit";
-  version = "15.0.6";
-
-  src = python3.pkgs.fetchPypi {
-    inherit pname version;
-    hash = "sha256-S06OQfDmDyutls21HxyQ016ku3FTTsDOP8Di67d9f+k=";
-  };
-
-  passthru = {
-    python = python3;
-  };
-
-  # Non-standard test suite. Needs custom checkPhase.
-  # Needs LLVM's `FileCheck` and `not`: `$out/bin/lit tests`
-  # There should be `llvmPackages.lit` since older LLVM versions may
-  # have the possibility of not correctly interfacing with newer lit versions
-  doCheck = false;
-
-  meta = {
-    description = "Portable tool for executing LLVM and Clang style test suites";
-    homepage = "http://llvm.org/docs/CommandGuide/lit.html";
-    license = lib.licenses.ncsa;
-    maintainers = with lib.maintainers; [ dtzWill ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab2a07cf481e..84c9d382f3d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18517,7 +18517,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  lit = callPackage ../development/tools/misc/lit { };
+  lit = with python3Packages; toPythonApplication lit;
 
   litecli = callPackage ../development/tools/database/litecli { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0b350e983bf..428ef9bf5249 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5678,6 +5678,8 @@ self: super: with self; {
     python3 = python;
   });
 
+  lit = callPackage ../development/python-modules/lit { };
+
   littleutils = callPackage ../development/python-modules/littleutils { };
 
   livelossplot = callPackage ../development/python-modules/livelossplot { };
