From: "Jo-Blade" <59778661+Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add files via upload
Date: Fri, 19 Aug 2022 09:27:50 +0000
Message-ID: <187416.patch.f8c6fef9dc88@nixpkgs.nixlore.dev>
In-Reply-To: <187416@nixpkgs.nixlore.dev>
References: <187416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187416/commits/f8c6fef9dc88d747eb86cb263de06e2debf88149
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove unused lines
update example config to show encryption settings
---
 .../services/matrix/mautrix-whatsapp.nix      | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index fa553e8e0f8b..7dafc1c44ee5 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -8,14 +8,6 @@ let
   cfg = config.services.mautrix-whatsapp;
   settingsFormat = pkgs.formats.yaml {};
   settingsFile = settingsFormat.generate "mautrix-whatsapp-config.yaml" cfg.settings;
-
-  puppetRegex = concatStringsSep
-    ".*"
-    (map
-      escapeRegex
-      (splitString
-        "{userid}"
-        cfg.settings.bridge.username_template));
 in {
   options = {
     services.mautrix-whatsapp = {
@@ -54,13 +46,18 @@ in {
         };
         example = literalExpression ''
           {
-            homeserver = {
-              address = "http://localhost:8008";
-            };
-
-            bridge.permissions = {
-              "mydomain.example" = "user";
-              "@admin:mydomain.example" = "admin";
+            homeserver.domain = "mydomain";
+      
+            bridge = {
+              permissions = {
+                "mydomain.example" = "user";
+                "@admin:mydomain.example" = "admin";
+              };
+      
+              encryption = {
+                allow = true;
+                default = true;
+              };
             };
           };
         '';
