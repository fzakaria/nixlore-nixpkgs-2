From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/installed-tests: allow excluding tests by regexp
Date: Thu, 20 Apr 2023 15:04:50 +0000
Message-ID: <227281.patch.00cddb32a2a1@nixpkgs.nixlore.dev>
In-Reply-To: <227281@nixpkgs.nixlore.dev>
References: <227281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227281/commits/00cddb32a2a16c6e7b7ec0103bd1996c764e9181
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a disgusting hack but upstream ginsttest-runner doesn't have an --exclude flag so...
---
 nixos/tests/installed-tests/default.nix | 32 ++++++++++++++-----------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
index 78a6325a245e..44bd9095d84a 100644
--- a/nixos/tests/installed-tests/default.nix
+++ b/nixos/tests/installed-tests/default.nix
@@ -30,13 +30,15 @@ let
       # Extra flags to pass to gnome-desktop-testing-runner.
     , testRunnerFlags ? []
 
+    , excludeTestRegex ? null
+
       # Extra attributes to pass to makeTest.
       # They will be recursively merged into the attrset created by this function.
     , ...
     }@args:
     makeTest
       (recursiveUpdate
-        rec {
+        {
           name = tested.name;
 
           meta = {
@@ -48,7 +50,15 @@ let
               testConfig
             ] ++ optional withX11 ../common/x11.nix;
 
-            environment.systemPackages = with pkgs; [ gnome-desktop-testing ];
+            environment.systemPackages = [
+              (pkgs.writeShellScriptBin "nixos-installed-tests-runner" ''
+                runner() {
+                  ${pkgs.gnome-desktop-testing}/bin/gnome-desktop-testing-runner ${escapeShellArgs testRunnerFlags} -d '${tested.installedTests}/share' "$@"
+                }
+
+                runner ${optionalString (excludeTestRegex != null) "$(runner --list | cut -d ' ' -f 1 | grep -v ${escapeShellArg excludeTestRegex})"}
+              '')
+            ];
 
             # The installed tests need to be added to the test VM’s closure.
             # Otherwise, their dependencies might not actually be registered
@@ -58,18 +68,11 @@ let
             environment.variables.TESTED_PACKAGE_INSTALLED_TESTS = "${tested.installedTests}/share";
           };
 
-          testScript =
-            optionalString withX11 ''
-              machine.wait_for_x()
-            '' +
-            optionalString (preTestScript != "") ''
-              ${preTestScript}
-            '' +
-            ''
-              machine.succeed(
-                  "gnome-desktop-testing-runner ${escapeShellArgs testRunnerFlags} -d '${tested.installedTests}/share'"
-              )
-            '';
+          testScript = concatLines [
+            (optionalString withX11 "machine.wait_for_x()")
+            preTestScript
+            "machine.succeed('nixos-installed-tests-runner')"
+          ];
         }
 
         (removeAttrs args [
@@ -78,6 +81,7 @@ let
           "preTestScript"
           "withX11"
           "testRunnerFlags"
+          "excludeTestRegex"
         ])
       );
 
