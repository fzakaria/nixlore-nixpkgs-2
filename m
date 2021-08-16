From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/smartdns: rewrite and simplify the systemd service
Date: Mon, 16 Aug 2021 10:13:57 +0000
Message-ID: <134305.patch.be7cb53e1c32@nixpkgs.nixlore.dev>
In-Reply-To: <134305@nixpkgs.nixlore.dev>
References: <134305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134305/commits/be7cb53e1c321beefd129f5152c1148657b0344c
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/smartdns.nix  | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
index f84c727f0343..fe34538dc9c9 100644
--- a/nixos/modules/services/networking/smartdns.nix
+++ b/nixos/modules/services/networking/smartdns.nix
@@ -52,11 +52,18 @@ in {
   config = lib.mkIf cfg.enable {
     services.smartdns.settings.bind = mkDefault ":${toString cfg.bindPort}";
 
-    systemd.packages = [ pkgs.smartdns ];
-    systemd.services.smartdns.wantedBy = [ "multi-user.target" ];
-    systemd.services.smartdns.restartTriggers = [ confFile ];
-    environment.etc."smartdns/smartdns.conf".source = confFile;
-    environment.etc."default/smartdns".source =
-      "${pkgs.smartdns}/etc/default/smartdns";
+    systemd.services.smartdns = {
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      unitConfig = {
+        StartLimitBurst = 0;
+        StartLimitIntervalSec = 60;
+      };
+      serviceConfig = {
+        ExecStart = "${pkgs.smartdns}/bin/smartdns -f -c ${confFile}";
+        Restart = "always";
+        TimeoutStopSec = 5;
+      };
+    };
   };
 }
