From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/sane: add `services.saned.openFirewall` option
Date: Tue, 07 Sep 2021 20:55:48 +0000
Message-ID: <137028.patch.674b67b67de8@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028/commits/674b67b67de88401753c64ebfe52055b948aaca2
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/sane.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 0fba22bda057..bd596f356dba 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -161,6 +161,12 @@ in
       '';
     };
 
+    services.saned.openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Configure the firewall to allow saned traffic to pass.";
+    };
+
     services.saned.extraConfig = mkOption {
       type = types.lines;
       default = "";
@@ -186,6 +192,7 @@ in
 
     (mkIf config.services.saned.enable {
       networking.firewall.connectionTrackingModules = [ "sane" ];
+      networking.firewall.allowedTCPPorts = mkIf config.services.saned.openFirewall [ 6566 ];
 
       systemd.services."saned@" = {
         description = "Scanner Service";
@@ -193,7 +200,7 @@ in
         serviceConfig = {
           User = "scanner";
           Group = "scanner";
-          ExecStart = "${pkg}/bin/saned";
+          ExecStart = "${wrappedPkg}/bin/saned";
         };
       };
 
