From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ups: add missing configuration files
Date: Sun, 30 Jan 2022 18:13:33 +0000
Message-ID: <157428.patch.7cbcf829b127@nixpkgs.nixlore.dev>
In-Reply-To: <157428@nixpkgs.nixlore.dev>
References: <157428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157428/commits/7cbcf829b127f493c28c22acf3eb3f2b2057b58f
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/ups.nix | 57 +++++++++++++++++++----
 1 file changed, 47 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index a4fc387befe8..6b567dbe7f7b 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -1,7 +1,5 @@
 { config, lib, pkgs, ... }:
 
-# TODO: This is not secure, have a look at the file docs/security.txt inside
-# the project sources.
 with lib;
 
 let
@@ -173,6 +171,38 @@ in
         '';
       };
 
+      upsdConf = mkOption {
+        type = types.str;
+        default = "${pkgs.nut}/etc/upsd.conf.sample";
+        example = "/run/secrets/upsd.conf";
+        description = ''
+          Path to the <filename>upsd.conf</filename> configuration file.
+          For majority of usecases the sample file can be used.
+
+          This file may contain secrets, and should not be in the nix store.
+        '';
+      };
+
+      upsdUsers = mkOption {
+        type = types.str;
+        example = "/run/secrets/upsd.users";
+        description = ''
+          Path to the <filename>upsd.users</filename> configuration file.
+
+          This file often contains secrets, and should not be in the nix store.
+        '';
+      };
+
+      upsmonConf = mkOption {
+        type = types.str;
+        example = "/run/secrets/upsmon.conf";
+        description = ''
+          Path to the <filename>upsmon.conf</filename> configuration file.
+
+          This file often contains secrets, and should not be in the nix store.
+        '';
+      };
+
       ups = mkOption {
         default = {};
         # see nut/etc/ups.conf.sample
@@ -191,9 +221,23 @@ in
 
     environment.systemPackages = [ pkgs.nut ];
 
+    systemd.services.ups-init = {
+      description = "Uninterruptible Power Supplies configuration updater";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+      script = ''
+        ln -sf ${cfg.upsmonConf} /etc/nut/upsmon.conf
+        ln -sf ${cfg.upsdUsers} /etc/nut/upsd.users
+        ln -sf ${cfg.upsdConf} /etc/nut/upsd.conf
+      '';
+    };
+
     systemd.services.upsmon = {
       description = "Uninterruptible Power Supplies (Monitor)";
-      after = [ "network.target" ];
+      after = [ "network.target" "ups-init.service" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         Type = "forking";
@@ -248,13 +292,6 @@ in
           "}
         '';
       "nut/upssched.conf".source = cfg.schedulerRules;
-      # These file are containing private informations and thus should not
-      # be stored inside the Nix store.
-      /*
-      "nut/upsd.conf".source = "";
-      "nut/upsd.users".source = "";
-      "nut/upsmon.conf".source = "";
-      */
     };
 
     power.ups.schedulerRules = mkDefault "${pkgs.nut}/etc/upssched.conf.sample";
