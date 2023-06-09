From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/sane: rename `netConf` option to `remoteHosts`
Date: Fri, 09 Jun 2023 15:56:54 +0000
Message-ID: <236869.patch.46dd54521e9c@nixpkgs.nixlore.dev>
In-Reply-To: <236869@nixpkgs.nixlore.dev>
References: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869/commits/46dd54521e9c463ffa4972acdffec24d89ed6115
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also change its type from a string to a list of strings (remote hosts/IP addresses).
---
 nixos/modules/services/hardware/sane.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 44107a1f31c7..be934829a782 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -23,7 +23,7 @@ let
     destination = "/etc/sane.d/net.conf";
     text = ''
       ${lib.optionalString config.services.saned.enable "localhost"}
-      ${config.hardware.sane.netConf}
+      ${lib.strings.concatStringsSep "\n" config.hardware.sane.remoteHosts}
     '';
   };
 
@@ -55,6 +55,13 @@ in
 
 {
 
+  imports = [
+    (mkRemovedOptionModule ["hardware" "sane" "netConf"] ''
+      The configuration for SANE remote hosts has been moved to the `remoteHosts` option,
+      which accepts now a list of IP addresses or hostnames as input.
+    '')
+  ];
+
   ###### interface
 
   options = {
@@ -127,12 +134,12 @@ in
       description = lib.mdDoc "The value of SANE_CONFIG_DIR.";
     };
 
-    hardware.sane.netConf = mkOption {
-      type = types.lines;
-      default = "";
-      example = "192.168.0.16";
+    hardware.sane.remoteHosts = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = ["192.168.0.16" "192.168.0.38"];
       description = lib.mdDoc ''
-        Network hosts that should be probed for remote scanners.
+        Network hosts providing scanners via a `saned`.
       '';
     };
 
