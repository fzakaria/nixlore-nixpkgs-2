From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/modules/testing/test-instrumentation.nix: get rid of `with lib;`
Date: Fri, 06 Jan 2023 15:34:05 +0000
Message-ID: <209325.patch.310134698d56@nixpkgs.nixlore.dev>
In-Reply-To: <209325@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325/commits/310134698d56f7206aa09d76ae9ac035bc136231
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/testing/test-instrumentation.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 028099c64643..00440db59b13 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -3,12 +3,9 @@
 
 { options, config, lib, pkgs, ... }:
 
-with lib;
-
 let
   qemu-common = import ../../lib/qemu-common.nix { inherit lib pkgs; };
 in
-
 {
 
   config = {
@@ -118,8 +115,8 @@ in
     boot.consoleLogLevel = 7;
 
     # Prevent tests from accessing the Internet.
-    networking.defaultGateway = mkOverride 150 "";
-    networking.nameservers = mkOverride 150 [ ];
+    networking.defaultGateway = lib.mkOverride 150 "";
+    networking.nameservers = lib.mkOverride 150 [ ];
 
     system.requiredKernelConfig = with config.lib.kernelConfig; [
       (isYes "SERIAL_8250_CONSOLE")
@@ -130,7 +127,7 @@ in
     networking.usePredictableInterfaceNames = false;
 
     # Make it easy to log in as root when running the test interactively.
-    users.users.root.initialHashedPassword = mkOverride 150 "";
+    users.users.root.initialHashedPassword = lib.mkOverride 150 "";
 
     services.xserver.displayManager.job.logToJournal = true;
 
