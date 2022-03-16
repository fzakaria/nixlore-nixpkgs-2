From: "Roland Synnestvedt" <contact@rsynnest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/unifi-video: rename openPorts to openFirewall
Date: Wed, 16 Mar 2022 07:27:14 +0000
Message-ID: <164377.patch.95a3f6ad266c@nixpkgs.nixlore.dev>
In-Reply-To: <164377@nixpkgs.nixlore.dev>
References: <164377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164377/commits/95a3f6ad266c1a340630bbdb4787e202bf9bd883
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/unifi-video.nix | 24 +++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/video/unifi-video.nix b/nixos/modules/services/video/unifi-video.nix
index 366a7111fde4..53acb9d79b91 100644
--- a/nixos/modules/services/video/unifi-video.nix
+++ b/nixos/modules/services/video/unifi-video.nix
@@ -145,13 +145,6 @@ in
         '';
       };
 
-      openPorts = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether or not to open the required ports on the firewall.
-        '';
-      };
 
       maximumJavaHeapSize = mkOption {
         type = types.nullOr types.int;
@@ -168,6 +161,13 @@ in
         defaultText = literalExpression ''"''${config.${opt.dataDir}}/unifi-video.pid"'';
         description = "Location of unifi-video pid file.";
       };
+    openFirewall = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether or not to open the required ports on the firewall.
+      '';
+    };
 
 };
 
@@ -182,7 +182,7 @@ config = mkIf cfg.enable {
     groups.unifi-video = {};
   };
 
-  networking.firewall = mkIf cfg.openPorts {
+    networking.firewall = mkIf cfg.openFirewall {
       # https://help.ui.com/hc/en-us/articles/217875218-UniFi-Video-Ports-Used
       allowedTCPPorts = [
         7080 # HTTP portal
@@ -261,7 +261,9 @@ config = mkIf cfg.enable {
 
   };
 
-  meta = {
-    maintainers = with lib.maintainers; [ rsynnest ];
-  };
+  imports = [
+    (mkRenamedOptionModule [ "services" "unifi-video" "openPorts" ] [ "services" "unifi-video" "openFirewall" ])
+  ];
+
+  meta.maintainers = with lib.maintainers; [ rsynnest ];
 }
