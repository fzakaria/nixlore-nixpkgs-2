From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] Allow multiple builds from one flake
Date: Sun, 30 Apr 2023 09:11:43 +0000
Message-ID: <229085.patch.93825bad1713@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/93825bad1713e2287b559f65a383d4ee995cccb4
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 42 ++++++++++++++++------
 nixos/tests/flake-auto-upgrade.nix         | 35 ++++++++++++++----
 2 files changed, 60 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index 1b85dacf2f7b..96027fc0dbc0 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -5,14 +5,18 @@ with lib;
 let
   nixCommand =
     "${pkgs.nix}/bin/nix --extra-experimental-features 'nix-command flakes'";
-  mkBuilds = attrs:
-    if length attrs == 0 then
-      ""
-    else ''
-      if ! ${nixCommand} build .#${head attrs};
+  mkBuilds = attrs: concatMapStrings mkBuild attrs;
+  mkBuild = attr:
+    if builtins.typeOf attr == "string" then ''
+      if ! ${nixCommand} build .#${attr};
       then
-        echo ${head attrs} >> fail.log
-        ${mkBuilds (tail attrs)}
+        echo ${attr} >> fail.log
+      fi
+    '' else ''
+      if ! ${nixCommand} build .#${attr.attr};
+      then
+        echo ${attr.attr} >> fail.log
+        ${mkBuilds attr.onFail}
       fi
     '';
   mkServices = name: cfg:
@@ -165,9 +169,27 @@ in {
                 lib.mdDoc "The branch which should be merged before update";
             };
             buildAttributes = mkOption {
-              type = types.listOf types.str;
-              description = lib.mdDoc
-                "Attributes to build. This will build until one of them succeeds";
+              type = with types;
+                listOf (oneOf [
+                  str
+                  (submodule (let
+                    attrWithFallback = {
+                      options = {
+                        attr = mkOption {
+                          type = str;
+                          description = lib.mdDoc "Attribute to build";
+                        };
+                        onFail = mkOption {
+                          type =
+                            listOf (oneOf [ str (submodule attrWithFallback) ]);
+                          description =
+                            lib.mdDoc "Attributes to build if attr failed";
+                        };
+                      };
+                    };
+                  in attrWithFallback))
+                ]);
+              description = lib.mdDoc "Attributes to build.";
             };
             updateFlake = mkOption {
               default = true;
diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
index 3c4e77fbc59b..bc516abd4a9c 100644
--- a/nixos/tests/flake-auto-upgrade.nix
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -8,8 +8,8 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
     aliceUsername = "alice";
     repohome = "/var/www/git/";
     nixOverlay = (_: prev: {
-      # we have to override nix because we can't build
-      # anything without a substituter for bootstrapping
+      # we have to override nix because we can't build anything
+      # without a substituter for the bootstrapping seed
       nix = (pkgs.writeShellScriptBin "nix" ''
         case $@ in
           *\ flake\ *)
@@ -27,7 +27,13 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
             fi
             ;;
           *\ build\ *attr2*)
-            touch ./result2
+            exit 1
+            ;;
+          *\ build\ *attr3*)
+            touch ./result3
+            ;;
+          *\ build\ *attr4*)
+            touch ./result4
             ;;
         esac
       '').overrideAttrs (_: { version = "2.2"; });
@@ -47,7 +53,16 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
               passwordFile = pkgs.writeText "password" alicePassword;
             };
             updateBranch = "update";
-            buildAttributes = [ "attr1" "attr2" ];
+            buildAttributes = [
+              {
+                attr = "attr1";
+                onFail = [{
+                  attr = "attr2";
+                  onFail = [ "attr3" ];
+                }];
+              }
+              "attr4"
+            ];
             failLogInCommitMsg = true;
           };
           ssh = {
@@ -57,7 +72,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
               key = snakeOilPrivateKey;
             };
             updateBranch = "update";
-            buildAttributes = [ "attr1" "attr2" ];
+            buildAttributes = [ "attr1" ];
           };
         };
         nixpkgs.overlays = [ nixOverlay ];
@@ -146,16 +161,22 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
         assert "2 /var/lib/flake-auto-upgrade-http/repo/fakeFlake" in builder.wait_until_succeeds("wc -l /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
         # attr1 is build
         builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result1")
+        # attr4 is build
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result4")
+        # make build of attr1 fail
         builder.succeed("touch /var/lib/flake-auto-upgrade-http/repo/failFile")
         builder.sleep(1)
         builder.systemctl("start flake-auto-upgrade-http")
-        # attr2 is build
-        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result2")
+        # attr3 is build
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result3")
+        # attr4 is build
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result4")
         # flake is changed again
         assert "3 /var/lib/flake-auto-upgrade-http/repo/fakeFlake" in builder.succeed("wc -l /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
         # Build failure is recorded in the commit message
         gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git fetch")
         gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git checkout update")
         assert "attr1 failed" in gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git log")
+        assert "attr2 failed" in gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git log")
       '';
   })
