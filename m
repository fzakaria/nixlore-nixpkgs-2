From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing-python: Avoid infinite recursion in node definitions
Date: Mon, 01 Nov 2021 12:55:32 +0000
Message-ID: <144110.patch.339bc4bed4f5@nixpkgs.nixlore.dev>
In-Reply-To: <144110@nixpkgs.nixlore.dev>
References: <144110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144110/commits/339bc4bed4f584bf45c8850b5193bc6704a82f3a
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass a version of the nodes without `additionalPaths` to `testScript`
in order to avoid infinite recursion when the test script refers to
any of the nodes' toplevel closures.
---
 nixos/lib/testing-python.nix | 50 ++++++++++++++----------------------
 1 file changed, 19 insertions(+), 31 deletions(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index cce017a6441d..0ab3876ada52 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -101,7 +101,6 @@ rec {
 
   # Generate convenience wrappers for running the test driver
   # has vlans, vms and test script defaulted through env variables
-  # also instantiates test script with nodes, if it's a function (contract)
   setupDriverForTest = {
       testScript
     , testName
@@ -143,12 +142,6 @@ rec {
         (node: builtins.match "^[A-z_]([A-z0-9_]+)?$" node == null)
         nodeHostNames;
 
-      testScript' =
-        # Call the test script with the computed nodes.
-        if lib.isFunction testScript
-        then testScript { inherit nodes; }
-        else testScript;
-
     in
     if lib.length invalidNodeNames > 0 then
       throw ''
@@ -161,9 +154,8 @@ rec {
       ''
     else lib.warnIf skipLint "Linting is disabled" (runCommand testDriverName
       {
-        inherit testName;
+        inherit testName testScript;
         nativeBuildInputs = [ makeWrapper ];
-        testScript = testScript';
         preferLocalBuild = true;
         passthru = passthru // {
           inherit nodes;
@@ -207,14 +199,16 @@ rec {
     , ...
     } @ t:
     let
-      nodes = qemu_pkg:
-        let
-          testScript' =
-            # Call the test script with the computed nodes.
-            if lib.isFunction testScript
-            then testScript { nodes = nodes qemu_pkg; }
-            else testScript;
+      # Instantiates test script with nodes, if it's a function (contract)
+      mkTestScript = qemu_pkg:
+        # Call the test script with the computed nodes.
+        if lib.isFunction testScript
+        then testScript { nodes = nodes qemu_pkg false; }
+        else testScript;
 
+      nodes = qemu_pkg: addAdditionalPaths:
+        let
+          testScript' = mkTestScript qemu_pkg;
           build-vms = import ./build-vms.nix {
             inherit system lib pkgs minimal specialArgs;
             extraConfigurations = extraConfigurations ++ [(
@@ -231,17 +225,9 @@ rec {
                 # copied to the image.
                 virtualisation.additionalPaths =
                   lib.optional
-                    # A testScript may evaluate nodes, which has caused
-                    # infinite recursions. The demand cycle involves:
-                    #   testScript -->
-                    #   nodes -->
-                    #   toplevel -->
-                    #   additionalPaths -->
-                    #   hasContext testScript' -->
-                    #   testScript (ad infinitum)
-                    # If we don't need to build an image, we can break this
-                    # cycle by short-circuiting when useNixStoreImage is false.
-                    (config.virtualisation.useNixStoreImage && builtins.hasContext testScript')
+                    (config.virtualisation.useNixStoreImage
+                     && addAdditionalPaths
+                     && builtins.hasContext testScript')
                     (pkgs.writeStringReferencesToFile testScript');
 
                 # Ensure we do not use aliases. Ideally this is only set
@@ -256,16 +242,18 @@ rec {
           );
 
       driver = setupDriverForTest {
-        inherit testScript enableOCR skipLint passthru;
+        inherit enableOCR skipLint passthru;
+        testScript = mkTestScript pkgs.qemu_test;
         testName = name;
         qemu_pkg = pkgs.qemu_test;
-        nodes = nodes pkgs.qemu_test;
+        nodes = nodes pkgs.qemu_test true;
       };
       driverInteractive = setupDriverForTest {
-        inherit testScript enableOCR skipLint passthru;
+        inherit enableOCR skipLint passthru;
+        testScript = mkTestScript pkgs.qemu;
         testName = name;
         qemu_pkg = pkgs.qemu;
-        nodes = nodes pkgs.qemu;
+        nodes = nodes pkgs.qemu true;
       };
 
       test =
