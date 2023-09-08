From: "Sophie Tauchert" <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geoclue2: add extraConfig option
Date: Fri, 08 Sep 2023 15:36:28 +0000
Message-ID: <254060.patch.95a5fb32b7f1@nixpkgs.nixlore.dev>
In-Reply-To: <254060@nixpkgs.nixlore.dev>
References: <254060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254060/commits/95a5fb32b7f14a115a1cb01ecae63e02b5dfb2c9
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/geoclue2.nix | 86 ++++++++++++--------
 1 file changed, 51 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index ec7afa03c656..9c63f54b6e0f 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -245,6 +245,19 @@ in
         '';
       };
 
+      extraConfig = lib.mkOption {
+        type = (pkgs.formats.ini { }).type;
+        default = { };
+        example = lib.literalExpression ''
+          {
+            network-nmea.nmea-socket = "/run/gnss-share.sock";
+          }
+        '';
+        description = ''
+          Extra configuration settings for geoclue2.
+        '';
+      };
+
     };
 
   };
@@ -323,42 +336,45 @@ in
     };
 
     environment.etc."geoclue/geoclue.conf".text = lib.generators.toINI { } (
-      {
-        agent = {
-          whitelist = lib.concatStringsSep ";" (
-            lib.lists.unique (
-              cfg.whitelistedAgents
-              ++ lib.optionals config.services.geoclue2.enableDemoAgent [ "geoclue-demo-agent" ]
-            )
-          );
-        };
-        network-nmea = {
-          enable = cfg.enableNmea;
-        };
-        "3g" = {
-          enable = cfg.enable3G;
-        };
-        cdma = {
-          enable = cfg.enableCDMA;
-        };
-        modem-gps = {
-          enable = cfg.enableModemGPS;
-        };
-        wifi =
-          {
-            enable = cfg.enableWifi;
-          }
-          // lib.optionalAttrs cfg.enableWifi {
-            url = cfg.geoProviderUrl;
-            submit-data = lib.boolToString cfg.submitData;
-            submission-url = cfg.submissionUrl;
-            submission-nick = cfg.submissionNick;
+      lib.foldl' lib.recursiveUpdate { } [
+        {
+          agent = {
+            whitelist = lib.concatStringsSep ";" (
+              lib.lists.unique (
+                cfg.whitelistedAgents
+                ++ lib.optionals config.services.geoclue2.enableDemoAgent [ "geoclue-demo-agent" ]
+              )
+            );
           };
-        static-source = {
-          enable = cfg.enableStatic;
-        };
-      }
-      // lib.mapAttrs' appConfigToINICompatible cfg.appConfig
+          network-nmea = {
+            enable = cfg.enableNmea;
+          };
+          "3g" = {
+            enable = cfg.enable3G;
+          };
+          cdma = {
+            enable = cfg.enableCDMA;
+          };
+          modem-gps = {
+            enable = cfg.enableModemGPS;
+          };
+          wifi =
+            {
+              enable = cfg.enableWifi;
+            }
+            // lib.optionalAttrs cfg.enableWifi {
+              url = cfg.geoProviderUrl;
+              submit-data = lib.boolToString cfg.submitData;
+              submission-url = cfg.submissionUrl;
+              submission-nick = cfg.submissionNick;
+            };
+          static-source = {
+            enable = cfg.enableStatic;
+          };
+        }
+        (lib.mapAttrs' appConfigToINICompatible cfg.appConfig)
+        cfg.extraConfig
+      ]
     );
 
     environment.etc.geolocation = lib.mkIf cfg.enableStatic {
