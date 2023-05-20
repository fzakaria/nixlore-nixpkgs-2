From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nix-optimise: cleanup, remove with lib
Date: Sat, 20 May 2023 00:47:33 +0000
Message-ID: <232920.patch.879c2dd588d4@nixpkgs.nixlore.dev>
In-Reply-To: <232920@nixpkgs.nixlore.dev>
References: <232920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232920/commits/879c2dd588d42e6c09bec256a09d262c7abdce9d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-optimise.nix | 34 +++++++-------------
 1 file changed, 11 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
index db8148c060e7..58fc1ea4162a 100644
--- a/nixos/modules/services/misc/nix-optimise.nix
+++ b/nixos/modules/services/misc/nix-optimise.nix
@@ -1,28 +1,21 @@
 { config, lib, ... }:
 
-with lib;
-
 let
   cfg = config.nix.optimise;
 in
 
 {
-
-  ###### interface
-
   options = {
-
     nix.optimise = {
-
-      automatic = mkOption {
+      automatic = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = lib.mdDoc "Automatically run the nix store optimiser at a specific time.";
       };
 
-      dates = mkOption {
+      dates = lib.mkOption {
         default = ["03:45"];
-        type = types.listOf types.str;
+        type = with lib.types; listOf str;
         description = lib.mdDoc ''
           Specification (in the format described by
           {manpage}`systemd.time(7)`) of the time at
@@ -32,9 +25,6 @@ in
     };
   };
 
-
-  ###### implementation
-
   config = {
     assertions = [
       {
@@ -43,14 +33,12 @@ in
       }
     ];
 
-    systemd.services.nix-optimise = lib.mkIf config.nix.enable
-      { description = "Nix Store Optimiser";
-        # No point this if the nix daemon (and thus the nix store) is outside
-        unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";
-        serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
-        startAt = optionals cfg.automatic cfg.dates;
-      };
-
+    systemd.services.nix-optimise = lib.mkIf config.nix.enable {
+      description = "Nix Store Optimiser";
+      # No point this if the nix daemon (and thus the nix store) is outside
+      unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";
+      serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
+      startAt = lib.optionals cfg.automatic cfg.dates;
+    };
   };
-
 }
