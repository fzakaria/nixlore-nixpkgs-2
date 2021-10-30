From: "Mrinal Purohit" <github@mrinalpurohit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ammonite: move nixos test to installCheckPhase
Date: Sat, 30 Oct 2021 08:44:28 +0000
Message-ID: <143813.patch.9e431da51578@nixpkgs.nixlore.dev>
In-Reply-To: <143813@nixpkgs.nixlore.dev>
References: <143813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143813/commits/9e431da51578ff00600d1fa5b25b8ffcd7a6afd3
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 -
 nixos/tests/ammonite.nix                    | 20 --------------------
 pkgs/development/tools/ammonite/default.nix | 12 ++++++++++--
 3 files changed, 10 insertions(+), 23 deletions(-)
 delete mode 100644 nixos/tests/ammonite.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 847c9b7e5672..6be38886bbb2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -26,7 +26,6 @@ in
   agda = handleTest ./agda.nix {};
   airsonic = handleTest ./airsonic.nix {};
   amazon-init-shell = handleTest ./amazon-init-shell.nix {};
-  ammonite = handleTest ./ammonite.nix {};
   apparmor = handleTest ./apparmor.nix {};
   atd = handleTest ./atd.nix {};
   atop = handleTest ./atop.nix {};
diff --git a/nixos/tests/ammonite.nix b/nixos/tests/ammonite.nix
deleted file mode 100644
index 4b674f35e3cb..000000000000
--- a/nixos/tests/ammonite.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ...} : {
-  name = "ammonite";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ nequissimus ];
-  };
-
-  nodes = {
-    amm =
-      { pkgs, ... }:
-        {
-          environment.systemPackages = [ (pkgs.ammonite.override { jre = pkgs.jre8; }) ];
-        };
-    };
-
-  testScript = ''
-    start_all()
-
-    amm.succeed("amm -c 'val foo = 21; println(foo * 2)' | grep 42")
-  '';
-})
diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index ab1ea2a82a33..157ee78d53cc 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, jre, nixosTests, writeScript, common-updater-scripts
+{ lib, stdenv, fetchurl, jre, writeScript, common-updater-scripts
 , git, nixfmt, nix, coreutils, gnused, disableRemoteLogging ? true }:
 
 with lib;
@@ -28,7 +28,6 @@ let
       '';
 
       passthru = {
-        tests = { inherit (nixosTests) ammonite; };
 
         updateScript = writeScript "update.sh" ''
           #!${stdenv.shell}
@@ -58,6 +57,15 @@ let
         '';
       };
 
+      doInstallCheck = true;
+      installCheckPhase = ''
+        runHook preInstallCheck
+
+        $out/bin/amm -c 'val foo = 21; println(foo * 2)' | grep 42
+
+        runHook postInstallCheck
+      '';
+
       meta = {
         description = "Improved Scala REPL";
         longDescription = ''
