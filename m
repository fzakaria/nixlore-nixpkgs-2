From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testers.testEqualDerivation: move from build-support/test-equal-derivation.nix
Date: Wed, 20 Apr 2022 12:31:57 +0000
Message-ID: <169436.patch.52a744b7f89a@nixpkgs.nixlore.dev>
In-Reply-To: <169436@nixpkgs.nixlore.dev>
References: <169436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169436/commits/52a744b7f89a9add978bc1d6cc5d92352580eca4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hello/default.nix      |  4 +-
 pkgs/build-support/test-equal-derivation.nix  | 43 -------------------
 pkgs/build-support/testers/default.nix        |  4 ++
 .../testers/test-equal-derivation.nix         | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 5 files changed, 51 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/build-support/test-equal-derivation.nix
 create mode 100644 pkgs/build-support/testers/default.nix
 create mode 100644 pkgs/build-support/testers/test-equal-derivation.nix

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index ce49cfd69ca8..ecb789282173 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , nixos
 , testVersion
-, testEqualDerivation
+, testers
 , hello
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     version = testVersion { package = hello; };
 
     invariant-under-noXlibs =
-      testEqualDerivation
+      testers.testEqualDerivation
         "hello must not be rebuilt when environment.noXlibs is set."
         hello
         (nixos { environment.noXlibs = true; }).pkgs.hello;
diff --git a/pkgs/build-support/test-equal-derivation.nix b/pkgs/build-support/test-equal-derivation.nix
deleted file mode 100644
index 652f3716b2a7..000000000000
--- a/pkgs/build-support/test-equal-derivation.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, runCommand, emptyFile, nix-diff }:
-
-/*
-  Checks that two packages produce the exact same build instructions.
-
-  This can be used to make sure that a certain difference of configuration,
-  such as the presence of an overlay does not cause a cache miss.
-
-  When the derivations are equal, the return value is an empty file.
-  Otherwise, the build log explains the difference via `nix-diff`.
-
-  Example:
-
-      testEqualDerivation
-        "The hello package must stay the same when enabling checks."
-        hello
-        (hello.overrideAttrs(o: { doCheck = true; }))
-
-*/
-assertion: a: b:
-let
-  drvA = builtins.unsafeDiscardOutputDependency a.drvPath or (throw "testEqualDerivation second argument must be a package");
-  drvB = builtins.unsafeDiscardOutputDependency b.drvPath or (throw "testEqualDerivation third argument must be a package");
-  name =
-    if a?name
-    then "testEqualDerivation-${a.name}"
-    else "testEqualDerivation";
-in
-if drvA == drvB then
-  emptyFile
-else
-  runCommand name
-    {
-      inherit assertion drvA drvB;
-      nativeBuildInputs = [ nix-diff ];
-    } ''
-      echo "$assertion"
-      echo "However, the derivations differ:"
-      echo
-      echo nix-diff $drvA $drvB
-      nix-diff $drvA $drvB
-      exit 1
-    ''
diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
new file mode 100644
index 000000000000..1d1effa37306
--- /dev/null
+++ b/pkgs/build-support/testers/default.nix
@@ -0,0 +1,4 @@
+{ pkgs, lib, callPackage }:
+{
+  testEqualDerivation = callPackage ./test-equal-derivation.nix { };
+}
diff --git a/pkgs/build-support/testers/test-equal-derivation.nix b/pkgs/build-support/testers/test-equal-derivation.nix
new file mode 100644
index 000000000000..652f3716b2a7
--- /dev/null
+++ b/pkgs/build-support/testers/test-equal-derivation.nix
@@ -0,0 +1,43 @@
+{ lib, runCommand, emptyFile, nix-diff }:
+
+/*
+  Checks that two packages produce the exact same build instructions.
+
+  This can be used to make sure that a certain difference of configuration,
+  such as the presence of an overlay does not cause a cache miss.
+
+  When the derivations are equal, the return value is an empty file.
+  Otherwise, the build log explains the difference via `nix-diff`.
+
+  Example:
+
+      testEqualDerivation
+        "The hello package must stay the same when enabling checks."
+        hello
+        (hello.overrideAttrs(o: { doCheck = true; }))
+
+*/
+assertion: a: b:
+let
+  drvA = builtins.unsafeDiscardOutputDependency a.drvPath or (throw "testEqualDerivation second argument must be a package");
+  drvB = builtins.unsafeDiscardOutputDependency b.drvPath or (throw "testEqualDerivation third argument must be a package");
+  name =
+    if a?name
+    then "testEqualDerivation-${a.name}"
+    else "testEqualDerivation";
+in
+if drvA == drvB then
+  emptyFile
+else
+  runCommand name
+    {
+      inherit assertion drvA drvB;
+      nativeBuildInputs = [ nix-diff ];
+    } ''
+      echo "$assertion"
+      echo "However, the derivations differ:"
+      echo
+      echo nix-diff $drvA $drvB
+      nix-diff $drvA $drvB
+      exit 1
+    ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 789360728dfd..04f02c4685ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -904,6 +904,8 @@ with pkgs;
   # lib functions depending on pkgs
   inherit (import ../pkgs-lib { inherit lib pkgs; }) formats;
 
+  testers = callPackage ../build-support/testers {};
+
   ### TOOLS
 
   _3llo = callPackage ../tools/misc/3llo { };
@@ -10650,8 +10652,6 @@ with pkgs;
 
   termplay = callPackage ../tools/misc/termplay { };
 
-  testEqualDerivation = callPackage ../build-support/test-equal-derivation.nix { };
-
   tetrd = callPackage ../applications/networking/tetrd { };
 
   tewisay = callPackage ../tools/misc/tewisay { };
