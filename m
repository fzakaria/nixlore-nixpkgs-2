From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <frederic.christ@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mautrix-whatsapp: move defaults back to options.
Date: Wed, 02 Aug 2023 19:41:13 +0000
Message-ID: <246842.patch.3a1f5757b968@nixpkgs.nixlore.dev>
In-Reply-To: <246842@nixpkgs.nixlore.dev>
References: <246842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246842/commits/3a1f5757b9684c2636ffae30169f68eba08e2e0a
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @nickcao this commit moves the defaults back to the
options. Only `homeserver.domain` stays in the config section since the
documentation module does not support referencing attributes of other
modules.
---
 .../services/matrix/mautrix-whatsapp.nix      | 83 +++++++++----------
 1 file changed, 41 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index c047d6638854..80c85980196f 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -18,7 +18,46 @@ in {
 
     settings = lib.mkOption {
       type = settingsFormat.type;
-      default = {};
+      default = {
+        appservice = {
+          address = "http://localhost:${toString appservicePort}";
+          hostname = "[::]";
+          port = appservicePort;
+          database = {
+            type = "sqlite3";
+            uri = "${dataDir}/mautrix-whatsapp.db";
+          };
+          id = "whatsapp";
+          bot = {
+            username = "whatsappbot";
+            displayname = "WhatsApp Bridge Bot";
+          };
+          as_token = "";
+          hs_token = "";
+        };
+        bridge = {
+          username_template = "whatsapp_{{.}}";
+          displayname_template = "{{if .BusinessName}}{{.BusinessName}}{{else if .PushName}}{{.PushName}}{{else}}{{.JID}}{{end}} (WA)";
+          double_puppet_server_map = {};
+          login_shared_secret_map = {};
+          command_prefix = "!wa";
+          permissions."*" = "relay";
+          relay.enabled = true;
+        };
+        logging = {
+          min_level = "info";
+          writers = [
+            {
+              type = "stdout";
+              format = "pretty-colored";
+            }
+            {
+              type = "file";
+              format = "json";
+            }
+          ];
+        };
+      };
       description = lib.mdDoc ''
         {file}`config.yaml` configuration as a Nix attribute set.
         Configuration options should match those described in
@@ -79,47 +118,7 @@ in {
 
   config = lib.mkIf cfg.enable {
     services.mautrix-whatsapp.settings = {
-      homeserver = {
-        domain = lib.mkDefault config.services.matrix-synapse.settings.server_name;
-      };
-      appservice = {
-        address = lib.mkDefault "http://localhost:${toString appservicePort}";
-        hostname = lib.mkDefault "[::]";
-        port = lib.mkDefault appservicePort;
-        database = {
-          type = lib.mkDefault "sqlite3";
-          uri = lib.mkDefault "${dataDir}/mautrix-whatsapp.db";
-        };
-        id = lib.mkDefault "whatsapp";
-        bot = {
-          username = lib.mkDefault "whatsappbot";
-          displayname = lib.mkDefault "WhatsApp Bridge Bot";
-        };
-        as_token = lib.mkDefault "";
-        hs_token = lib.mkDefault "";
-      };
-      bridge = {
-        username_template = lib.mkDefault "whatsapp_{{.}}";
-        displayname_template = lib.mkDefault "{{if .BusinessName}}{{.BusinessName}}{{else if .PushName}}{{.PushName}}{{else}}{{.JID}}{{end}} (WA)";
-        double_puppet_server_map = lib.mkDefault {};
-        login_shared_secret_map = lib.mkDefault {};
-        command_prefix = lib.mkDefault "!wa";
-        permissions."*" = lib.mkDefault "relay";
-        relay.enabled = lib.mkDefault true;
-      };
-      logging = {
-        min_level = lib.mkDefault "info";
-        writers = [
-          {
-            type = lib.mkDefault "stdout";
-            format = lib.mkDefault "pretty-colored";
-          }
-          {
-            type = lib.mkDefault "file";
-            format = lib.mkDefault "json";
-          }
-        ];
-      };
+      homeserver.domain = lib.mkDefault config.services.matrix-synapse.settings.server_name;
     };
 
     systemd.services.mautrix-whatsapp = {
