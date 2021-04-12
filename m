From: "Hedtke, Moritz" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Start conversion
Date: Mon, 12 Apr 2021 20:34:49 +0000
Message-ID: <119262.patch.1318185cc4e4@nixpkgs.nixlore.dev>
In-Reply-To: <119262@nixpkgs.nixlore.dev>
References: <119262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119262/commits/1318185cc4e4a2c220296fbb7945227a9b542d52
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 62 +++++++++-----------
 1 file changed, 29 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 3ad43623df30..92da2b92b3d7 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -48,32 +48,36 @@ in {
       description = "Group under which Peertube runs";
     };
 
-    localDomain = lib.mkOption {
-      type = lib.types.str;
-      example = "peertube.example.com";
-      description = "The domain serving your PeerTube instance.";
-    };
-
-    listenHttp = lib.mkOption {
-      type = lib.types.int;
-      default = 9000;
-      description = "listen port for HTTP server";
-    };
-
-    listenWeb = lib.mkOption {
-      type = lib.types.int;
-      default = 443;
-      description = "listen port for WEB server";
-    };
-
-    enableWebHttps = lib.mkOption {
-      type = lib.types.bool;
-      default = true;
-      description = "Enable or disable HTTPS protocol";
-    };
-
     settings = lib.mkOption {
-      type = settingsFormat.type;
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options.listen = {
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 9000;
+            description = "listen port for HTTP server";
+          };
+        };
+
+        options.webserver = {
+          https = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Enable or disable HTTPS protocol";
+          };
+          hostname = lib.mkOption {
+            type = lib.types.str;
+            default = null;
+            description = "Server name of reverse proxy";
+          };
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 443;
+            description = "listen port for WEB server";
+          };
+        };
+      };
       default = {};
       description = ''
         <link xlink:href="https://example.com/docs/foo">Configuration for peertube</link>
@@ -215,14 +219,6 @@ in {
     ];
 
     services.peertube.settings = {
-      listen = {
-        port = cfg.listenHttp;
-      };
-      webserver = {
-        https = cfg.enableWebHttps;
-        hostname = cfg.hostname;
-        port = cfg.listenWeb;
-      };
       redis = {
         hostname = cfg.redis.host;
         port = cfg.redis.port;
