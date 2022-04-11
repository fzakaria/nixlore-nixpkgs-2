From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.faiss: conventional "tests.nix" name
Date: Mon, 11 Apr 2022 00:01:26 +0000
Message-ID: <168197.patch.cd43db0c948f@nixpkgs.nixlore.dev>
In-Reply-To: <168197@nixpkgs.nixlore.dev>
References: <168197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168197/commits/cd43db0c948f1c2e6650ad6eae2ef88a8cca6e12
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/faiss/default.nix  |  2 +-
 .../science/math/faiss/pytest-suite.nix       | 30 -------------------
 .../libraries/science/math/faiss/tests.nix    | 30 +++++++++++++++++++
 3 files changed, 31 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/libraries/science/math/faiss/pytest-suite.nix
 create mode 100644 pkgs/development/libraries/science/math/faiss/tests.nix

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index d62be5cce41c..f2d5e29f6a4a 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation {
           demo_ivfpq_indexing && touch $out
         '';
     } // lib.optionalAttrs pythonSupport {
-      pytest = pythonPackages.callPackage ./pytest-suite.nix { };
+      pytest = pythonPackages.callPackage ./tests.nix { };
     };
   };
 
diff --git a/pkgs/development/libraries/science/math/faiss/pytest-suite.nix b/pkgs/development/libraries/science/math/faiss/pytest-suite.nix
deleted file mode 100644
index fcf57a8bc9fd..000000000000
--- a/pkgs/development/libraries/science/math/faiss/pytest-suite.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, buildPythonPackage
-, faiss
-, scipy
-, pytestCheckHook
-}:
-
-assert faiss.pythonSupport;
-
-buildPythonPackage {
-  pname = "faiss-pytest-suite";
-  inherit (faiss) version;
-
-  src = "${faiss.src}/tests";
-
-  dontBuild = true;
-  dontInstall = true;
-
-  # Tests that need GPUs and would fail in the sandbox
-  disabledTestPaths = lib.optionals faiss.cudaSupport [
-    "test_contrib.py"
-  ];
-
-  checkInputs = [
-    faiss
-    pytestCheckHook
-    scipy
-  ] ++
-  faiss.extra-requires.all;
-}
diff --git a/pkgs/development/libraries/science/math/faiss/tests.nix b/pkgs/development/libraries/science/math/faiss/tests.nix
new file mode 100644
index 000000000000..fcf57a8bc9fd
--- /dev/null
+++ b/pkgs/development/libraries/science/math/faiss/tests.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, faiss
+, scipy
+, pytestCheckHook
+}:
+
+assert faiss.pythonSupport;
+
+buildPythonPackage {
+  pname = "faiss-pytest-suite";
+  inherit (faiss) version;
+
+  src = "${faiss.src}/tests";
+
+  dontBuild = true;
+  dontInstall = true;
+
+  # Tests that need GPUs and would fail in the sandbox
+  disabledTestPaths = lib.optionals faiss.cudaSupport [
+    "test_contrib.py"
+  ];
+
+  checkInputs = [
+    faiss
+    pytestCheckHook
+    scipy
+  ] ++
+  faiss.extra-requires.all;
+}
