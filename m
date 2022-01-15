From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] wg-netmanager: fix service
Date: Sat, 15 Jan 2022 22:07:43 +0000
Message-ID: <155149.patch.0bc0a1a3d08b@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/0bc0a1a3d08b07c7b1efd5a897e3c30fa02ab669
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/wg-netmanager.nix     | 23 ++++---------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/wg-netmanager.nix b/nixos/modules/services/networking/wg-netmanager.nix
index 2db9f082cae1..76ee24223b3f 100644
--- a/nixos/modules/services/networking/wg-netmanager.nix
+++ b/nixos/modules/services/networking/wg-netmanager.nix
@@ -4,18 +4,12 @@ with lib;
 
 let
   cfg = config.services.wg-netmanager;
-
 in
 {
 
-  ###### interface
-
   options = {
-
     services.wg-netmanager = {
-
       enable = mkEnableOption "Wireguard network manager";
-
       package = mkOption {
         type = types.package;
         default = pkgs.wg-netmanager;
@@ -24,14 +18,11 @@ in
           wg-netmanager derivation to use.
         '';
       };
-
     };
-
   };
 
   ###### implementation
-
-  config = mkIf cfg.enable (
+  config = mkIf cfg.enable {
 
     systemd.services.wg-netmanager = {
       description = "Wireguard network manager";
@@ -48,15 +39,11 @@ in
           "/tmp"  # wg-netmanager creates files in /tmp before deleting them after use
         ];
       unitConfig =  {
-        ConditionPathExists = "/etc/wg_netmanager/network.yaml";
-        ConditionPathExists = "/etc/wg_netmanager/peer.yaml";
+        ConditionPathExists = ["/etc/wg_netmanager/network.yaml" "/etc/wg_netmanager/peer.yaml"];
       };
     };
-
-  );
-
-  meta = {
-    maintainers = with lib.maintainers; [ gin66 ];
-    # doc = ./wg-netmanager.xml;
+   };
   };
+
+  meta.maintainers = with maintainers; [ gin66 ];
 }
