From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/adguardhome: make config path configurable
Date: Sat, 24 Jul 2021 15:49:53 +0000
Message-ID: <131356.patch.4ca8aac2dc45@nixpkgs.nixlore.dev>
In-Reply-To: <131356@nixpkgs.nixlore.dev>
References: <131356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131356/commits/4ca8aac2dc4510df76b9c236bb3577bb4ce34fe6
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/adguardhome.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 4388ef2b7e57..78f6fa029c0b 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -9,7 +9,7 @@ let
     "--no-check-update"
     "--pidfile /run/AdGuardHome/AdGuardHome.pid"
     "--work-dir /var/lib/AdGuardHome/"
-    "--config /var/lib/AdGuardHome/AdGuardHome.yaml"
+    "--config ${cfg.configPath}"
     "--host ${cfg.host}"
     "--port ${toString cfg.port}"
   ] ++ cfg.extraArgs);
@@ -35,6 +35,14 @@ in
       '';
     };
 
+    configPath = mkOption {
+      type = path;
+      default = "/var/lib/AdGuardHome/AdGuardHome.yaml";
+      description = ''
+        Location of config file for AdGuardHome.
+      '';
+    };
+
     openFirewall = mkOption {
       default = false;
       type = bool;
