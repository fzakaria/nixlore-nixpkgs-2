From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/sane: add option to enable/disable airscan support
Date: Fri, 09 Jun 2023 15:56:53 +0000
Message-ID: <236869.patch.12f87f0ce487@nixpkgs.nixlore.dev>
In-Reply-To: <236869@nixpkgs.nixlore.dev>
References: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869/commits/12f87f0ce487981d72630f3c407dbcde44511eb1
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/sane.nix | 25 ++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 4c2a6d6a22bd..44107a1f31c7 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, options, pkgs, ... }:
 
 with lib;
 
@@ -32,7 +32,19 @@ let
     LD_LIBRARY_PATH = [ "/etc/sane-libs" ];
   };
 
-  backends = [ pkg netConf ] ++ optional config.services.saned.enable sanedConf ++ config.hardware.sane.extraBackends;
+  backends = [ pkg netConf ]
+    ++ optional config.services.saned.enable sanedConf
+    ++ (
+      if
+        # airscan was explicitly disabled
+        (options.hardware.sane.airscan.enable == true && config.hardware.sane.airscan.enable == false)
+      then
+        # ...ensure, the sane-airscan pkg is not listed in extraBackends
+        lib.lists.remove pkgs.sane-airscan config.hardware.sane.extraBackends
+      else
+        # ...just use extraBackends and if airscan is enabled, add sane-airscan
+        lib.lists.unique (config.hardware.sane.extraBackends ++ (optional config.hardware.sane.airscan.enable pkgs.sane-airscan))
+    );
   saneConfig = pkgs.mkSaneConfig { paths = backends; inherit (config.hardware.sane) disabledDefaultBackends enabledDefaultBackends; };
 
   enabled = config.hardware.sane.enable || config.services.saned.enable;
@@ -80,6 +92,15 @@ in
       example = literalExpression "[ pkgs.hplipWithPlugin pkgs.sane-airscan ]";
     };
 
+    hardware.sane.airscan.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Enable SANE AirScan, to use network connected scanners based on
+        the WSD or eSCL protocol.
+      '';
+    };
+
     hardware.sane.disabledDefaultBackends = mkOption {
       type = types.listOf types.str;
       default = [];
