From: "Yurii Matsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/appgate-sdp: make package configurable
Date: Tue, 06 Apr 2021 17:38:55 +0000
Message-ID: <118678.patch.d912faf9c31e@nixpkgs.nixlore.dev>
In-Reply-To: <118678@nixpkgs.nixlore.dev>
References: <118678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118678/commits/d912faf9c31e7d2f6134953798c80a16cc3b19c4
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/appgate-sdp.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/appgate-sdp.nix b/nixos/modules/programs/appgate-sdp.nix
index 1dec4ecf9ecc..420c1001ebc1 100644
--- a/nixos/modules/programs/appgate-sdp.nix
+++ b/nixos/modules/programs/appgate-sdp.nix
@@ -2,22 +2,32 @@
 
 with lib;
 
+let
+  cfg = config.programs.appgate-sdp;
+in
 {
   options = {
     programs.appgate-sdp = {
       enable = mkEnableOption
         "AppGate SDP VPN client";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.appgate-sdp;
+        defaultText = "pkgs.appgate-sdp";
+        description = "appgate-sdp package to use.";
+      };
     };
   };
 
-  config = mkIf config.programs.appgate-sdp.enable {
+  config = mkIf cfg.enable {
     boot.kernelModules = [ "tun" ];
-    environment.systemPackages = [ pkgs.appgate-sdp ];
-    services.dbus.packages = [ pkgs.appgate-sdp ];
+    environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
     systemd = {
-      packages = [ pkgs.appgate-sdp ];
+      packages = [ cfg.package ];
       # https://github.com/NixOS/nixpkgs/issues/81138
-      services.appgatedriver.wantedBy =  [ "multi-user.target" ];
+      services.appgatedriver.wantedBy = [ "multi-user.target" ];
     };
   };
 }
