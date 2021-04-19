From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/drbd: cleanup module; make drbd-utils available on service path
Date: Mon, 19 Apr 2021 21:24:54 +0000
Message-ID: <119904.patch.9cde9f14bd86@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904/commits/9cde9f14bd86e94bca90cac7c194894c4c6b716a
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `adjust all` instead of `up all` because `up all` can fail if
something is already up.
---
 .../services/network-filesystems/drbd.nix     | 32 ++++++-------------
 1 file changed, 10 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/drbd.nix b/nixos/modules/services/network-filesystems/drbd.nix
index 4b42baba3eb1..a66366b39c12 100644
--- a/nixos/modules/services/network-filesystems/drbd.nix
+++ b/nixos/modules/services/network-filesystems/drbd.nix
@@ -1,5 +1,3 @@
-# Support for DRBD, the Distributed Replicated Block Device.
-
 { config, lib, pkgs, ... }:
 
 with lib;
@@ -8,18 +6,9 @@ let cfg = config.services.drbd; in
 
 {
 
-  ###### interface
-
   options = {
 
-    services.drbd.enable = mkOption {
-      default = false;
-      type = types.bool;
-      description = ''
-        Whether to enable support for DRBD, the Distributed Replicated
-        Block Device.
-      '';
-    };
+    services.drbd.enable = mkEnableOption "support for DRBD, the Distributed Replicated Block Device";
 
     services.drbd.config = mkOption {
       default = "";
@@ -31,9 +20,6 @@ let cfg = config.services.drbd; in
 
   };
 
-
-  ###### implementation
-
   config = mkIf cfg.enable {
 
     environment.systemPackages = [ pkgs.drbd-utils ];
@@ -42,13 +28,13 @@ let cfg = config.services.drbd; in
 
     boot.kernelModules = [ "drbd" ];
 
-    boot.extraModprobeConfig =
-      ''
-        options drbd usermode_helper=/run/current-system/sw/bin/drbdadm
-      '';
+    boot.extraModprobeConfig = ''
+      options drbd usermode_helper=/run/current-system/sw/bin/drbdadm
+    '';
 
-    environment.etc."drbd.conf" =
-      { source = pkgs.writeText "drbd.conf" cfg.config; };
+    environment.etc."drbd.conf" = {
+      source = pkgs.writeText "drbd.conf" cfg.config;
+    };
 
     systemd.services.drbd = {
       description = "Distributed Replicated Block Device";
@@ -59,13 +45,15 @@ let cfg = config.services.drbd; in
         Type = "oneshot";
         RemainAfterExit = "yes";
       };
+      path = [ pkgs.drbd-utils ];
+      restartTriggers = [ config.environment.etc."drbd.conf".source ];
       preStart = ''
         # Check the configuration file for syntax errors
         ${pkgs.drbd-utils}/bin/drbdadm sh-nop
       '';
       script = ''
         # Activate all resources on start
-        ${pkgs.drbd-utils}/bin/drbdadm up all
+        ${pkgs.drbd-utils}/bin/drbdadm adjust all
       '';
       reload = ''
         # Re-adjust everything on reload
