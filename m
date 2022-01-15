From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] wg-netmanager: fix service
Date: Sat, 15 Jan 2022 22:07:48 +0000
Message-ID: <155149.patch.033c8141ab6e@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/033c8141ab6ec7f57d0a9bb507a7af01e8b1a978
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/wg-netmanager.nix  | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/wg-netmanager.nix b/nixos/modules/services/networking/wg-netmanager.nix
index 1c74deb078d5..07679cd85457 100644
--- a/nixos/modules/services/networking/wg-netmanager.nix
+++ b/nixos/modules/services/networking/wg-netmanager.nix
@@ -10,20 +10,12 @@ in
   options = {
     services.wg-netmanager = {
       enable = mkEnableOption "Wireguard network manager";
-      package = mkOption {
-        type = types.package;
-        default = pkgs.wg-netmanager;
-        defaultText = literalExpression "pkgs.wg-netmanager";
-        description = ''
-          wg-netmanager derivation to use.
-        '';
-      };
     };
   };
 
   ###### implementation
   config = mkIf cfg.enable {
-
+    # NOTE: wg-netmanager runs as root
     systemd.services.wg-netmanager = {
       description = "Wireguard network manager";
       wantedBy = [ "multi-user.target" ];
@@ -31,18 +23,18 @@ in
       serviceConfig = {
         Type = "simple";
         Restart = "on-failure";
-        ExecStart = "${cfg.package}/bin/wg_netmanager";
+        ExecStart = "${pkgs.wg-netmanager}/bin/wg_netmanager";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         ExecStop = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
 
         ReadWritePaths = [
           "/tmp"  # wg-netmanager creates files in /tmp before deleting them after use
         ];
+      };
       unitConfig =  {
         ConditionPathExists = ["/etc/wg_netmanager/network.yaml" "/etc/wg_netmanager/peer.yaml"];
       };
     };
-   };
   };
 
   meta.maintainers = with maintainers; [ gin66 ];
