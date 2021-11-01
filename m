From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dhallToNix: rename file from build-support/dhall-to-nix.nix to build-support/dhall/to-nix.nix
Date: Mon, 01 Nov 2021 06:19:10 +0000
Message-ID: <144076.patch.32c93844f5c1@nixpkgs.nixlore.dev>
In-Reply-To: <144076@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076/commits/32c93844f5c14cf7135f96b27649dc8e36442866
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dhall-to-nix.nix | 38 -----------------------------
 pkgs/build-support/dhall/to-nix.nix | 38 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +-
 3 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/build-support/dhall-to-nix.nix
 create mode 100644 pkgs/build-support/dhall/to-nix.nix

diff --git a/pkgs/build-support/dhall-to-nix.nix b/pkgs/build-support/dhall-to-nix.nix
deleted file mode 100644
index 96cc16e16f36..000000000000
--- a/pkgs/build-support/dhall-to-nix.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-/* `dhallToNix` is a utility function to convert expressions in the Dhall
-    configuration language to their corresponding Nix expressions.
-
-    Example:
-      dhallToNix "{ foo = 1, bar = True }"
-      => { foo = 1; bar = true; }
-      dhallToNix "λ(x : Bool) → x == False"
-      => x : x == false
-      dhallToNix "λ(x : Bool) → x == False" false
-      => true
-
-    See https://hackage.haskell.org/package/dhall-nix/docs/Dhall-Nix.html for
-    a longer tutorial
-
-    Note that this uses "import from derivation", meaning that Nix will perform
-    a build during the evaluation phase if you use this `dhallToNix` utility
-*/
-{ stdenv, dhall-nix, writeText }:
-
-let
-  dhallToNix = code :
-    let
-      file = writeText "dhall-expression" code;
-
-      drv = stdenv.mkDerivation {
-        name = "dhall-compiled.nix";
-
-        buildCommand = ''
-          dhall-to-nix <<< "${file}" > $out
-        '';
-
-        buildInputs = [ dhall-nix ];
-      };
-
-    in
-      import drv;
-in
-  dhallToNix
diff --git a/pkgs/build-support/dhall/to-nix.nix b/pkgs/build-support/dhall/to-nix.nix
new file mode 100644
index 000000000000..96cc16e16f36
--- /dev/null
+++ b/pkgs/build-support/dhall/to-nix.nix
@@ -0,0 +1,38 @@
+/* `dhallToNix` is a utility function to convert expressions in the Dhall
+    configuration language to their corresponding Nix expressions.
+
+    Example:
+      dhallToNix "{ foo = 1, bar = True }"
+      => { foo = 1; bar = true; }
+      dhallToNix "λ(x : Bool) → x == False"
+      => x : x == false
+      dhallToNix "λ(x : Bool) → x == False" false
+      => true
+
+    See https://hackage.haskell.org/package/dhall-nix/docs/Dhall-Nix.html for
+    a longer tutorial
+
+    Note that this uses "import from derivation", meaning that Nix will perform
+    a build during the evaluation phase if you use this `dhallToNix` utility
+*/
+{ stdenv, dhall-nix, writeText }:
+
+let
+  dhallToNix = code :
+    let
+      file = writeText "dhall-expression" code;
+
+      drv = stdenv.mkDerivation {
+        name = "dhall-compiled.nix";
+
+        buildCommand = ''
+          dhall-to-nix <<< "${file}" > $out
+        '';
+
+        buildInputs = [ dhall-nix ];
+      };
+
+    in
+      import drv;
+in
+  dhallToNix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0543ac09be1c..d0d1b6f1a03c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -301,7 +301,7 @@ with pkgs;
 
   crow-translate = libsForQt5.callPackage ../applications/misc/crow-translate { };
 
-  dhallToNix = callPackage ../build-support/dhall-to-nix.nix { };
+  dhallToNix = callPackage ../build-support/dhall/to-nix.nix { };
 
   deadcode = callPackage ../development/tools/deadcode { };
 
