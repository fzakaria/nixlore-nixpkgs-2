From: "MinerSebas" <scherthan_sebastian@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba-wsdd: Add `openFirewall` option
Date: Wed, 14 Dec 2022 14:55:00 +0000
Message-ID: <206088.patch.f8a803375d39@nixpkgs.nixlore.dev>
In-Reply-To: <206088@nixpkgs.nixlore.dev>
References: <206088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206088/commits/f8a803375d3912eaf1e8ee1ecdf0bf8e061231c0
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/samba-wsdd.nix  | 16 ++++++++++++++--
 nixos/tests/samba-wsdd.nix                       |  6 ++----
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/samba-wsdd.nix b/nixos/modules/services/network-filesystems/samba-wsdd.nix
index 24407f05de6a..a1ddb6069741 100644
--- a/nixos/modules/services/network-filesystems/samba-wsdd.nix
+++ b/nixos/modules/services/network-filesystems/samba-wsdd.nix
@@ -15,10 +15,16 @@ in {
         ::: {.note}
         If you use the firewall consider adding the following:
 
-            networking.firewall.allowedTCPPorts = [ 5357 ];
-            networking.firewall.allowedUDPPorts = [ 3702 ];
+            services.samba-wsdd.openFirewall = true;
         :::
       '');
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to automatically open the necessary ports in the firewall.
+        '';
+      };
       interface = mkOption {
         type = types.nullOr types.str;
         default = null;
@@ -68,6 +74,9 @@ in {
   };
 
   config = mkIf cfg.enable {
+    warnings = optional
+      (config.services.samba.openFirewall && !cfg.openFirewall)
+      "If samba.openFirewall is true, then samba-wsdd.openFirewall should also be true.";
 
     environment.systemPackages = [ pkgs.wsdd ];
 
@@ -120,5 +129,8 @@ in {
         SystemCallFilter = "~@cpu-emulation @debug @mount @obsolete @privileged @resources";
       };
     };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 5357 ];
+    networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ 3702 ];
   };
 }
diff --git a/nixos/tests/samba-wsdd.nix b/nixos/tests/samba-wsdd.nix
index 0e3185b0c684..666a626d1b4a 100644
--- a/nixos/tests/samba-wsdd.nix
+++ b/nixos/tests/samba-wsdd.nix
@@ -8,25 +8,23 @@ import ./make-test-python.nix ({ pkgs, ... }:
     client_wsdd = { pkgs, ... }: {
       services.samba-wsdd = {
         enable = true;
+        openFirewall = true;
         interface = "eth1";
         workgroup = "WORKGROUP";
         hostname = "CLIENT-WSDD";
         discovery = true;
         extraOptions = [ "--no-host" ];
       };
-      networking.firewall.allowedTCPPorts = [ 5357 ];
-      networking.firewall.allowedUDPPorts = [ 3702 ];
     };
 
     server_wsdd = { ... }: {
       services.samba-wsdd = {
         enable = true;
+        openFirewall = true;
         interface = "eth1";
         workgroup = "WORKGROUP";
         hostname = "SERVER-WSDD";
       };
-      networking.firewall.allowedTCPPorts = [ 5357 ];
-      networking.firewall.allowedUDPPorts = [ 3702 ];
     };
   };
 
