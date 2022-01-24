From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/adguardhome: improve configFile creation
Date: Mon, 24 Jan 2022 16:04:38 +0000
Message-ID: <156547.patch.2a15fd9aeb3c@nixpkgs.nixlore.dev>
In-Reply-To: <156547@nixpkgs.nixlore.dev>
References: <156547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156547/commits/2a15fd9aeb3cf234b23758d11955055353f2adaf
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/adguardhome.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 98ddf0716087..7bf4e278810f 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -12,17 +12,16 @@ let
     "--config /var/lib/AdGuardHome/AdGuardHome.yaml"
   ] ++ cfg.extraArgs);
 
-  baseConfig = {
+  superSettings = {
     bind_host = cfg.host;
     bind_port = cfg.port;
   };
 
   configFile = pkgs.writeTextFile {
     name = "AdGuardHome.yaml";
-    text = builtins.toJSON (recursiveUpdate cfg.settings baseConfig);
+    text = builtins.toJSON (cfg.settings // superSettings);
     checkPhase = "${pkgs.adguardhome}/bin/adguardhome -c $out --check-config";
   };
-
 in {
   options.services.adguardhome = with types; {
     enable = mkEnableOption "AdGuard Home network-wide ad blocker";
@@ -101,6 +100,18 @@ in {
         message =
           "AdGuard setting dns.bootstrap_dns needs to be configured for a minimal working configuration";
       }
+      {
+        assertion = cfg.settings != { }
+          -> !(hasAttr "bind_host" cfg.settings);
+        message =
+          "AdGuard setting bind_host needs to be configured through services.adguardhome.host";
+      }
+      {
+        assertion = cfg.settings != { }
+          -> !(hasAttr "bind_port" cfg.settings);
+        message =
+          "AdGuard setting bind_port needs to be configured through services.adguardhome.port";
+      }
     ];
 
     systemd.services.adguardhome = {
