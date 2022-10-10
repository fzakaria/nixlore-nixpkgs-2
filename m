From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dendrite: Clean up database options, add global database option
Date: Mon, 10 Oct 2022 15:08:49 +0000
Message-ID: <195376.patch.554400ed9218@nixpkgs.nixlore.dev>
In-Reply-To: <195376@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376/commits/554400ed921871347836aa8a029579b84e6276f6
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/dendrite.nix | 118 ++++++++++++++-------
 1 file changed, 80 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
index a5fea3da4844..7786cd36481e 100644
--- a/nixos/modules/services/matrix/dendrite.nix
+++ b/nixos/modules/services/matrix/dendrite.nix
@@ -121,14 +121,20 @@ in
               numbers and email addresses
             '';
           };
-        };
-        options.app_service_api.database = {
-          connection_string = lib.mkOption {
-            type = lib.types.str;
-            default = "file:federationapi.db";
-            description = lib.mdDoc ''
-              Database for the Appservice API.
-            '';
+          database = {
+            connection_string = lib.mkOption {
+              type = lib.types.str;
+              example = "postgres:///dendrite?host=/run/postgresql";
+              default = "";
+              description =  lib.mdDoc ''
+                Connection string for global database connection
+                pool. Either specify only this option and none of the
+                other `connection_string` options, or omit this option
+                and specify all the other `connection_string`
+                options. Cannot be a SQLite database, i.e. cannot
+                start with `file:`.
+              '';
+            };
           };
         };
         options.client_api = {
@@ -144,18 +150,23 @@ in
         options.federation_api.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:federationapi.db";
+            example = "file:dendrite_federationapi.db";
+            default = "";
             description = lib.mdDoc ''
-              Database for the Federation API.
+              Database for the Federation API. Do not use with
+              {option}`services.dendrite.settings.global.database.connection_string`.
             '';
           };
         };
         options.key_server.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:keyserver.db";
+            example = "file:dendrite_keyserver.db";
+            default = "";
             description = lib.mdDoc ''
-              Database for the Key Server (for end-to-end encryption).
+              Database for the Key Server (for end-to-end
+              encryption). Do not use with
+              {option}`services.dendrite.settings.global.database.connection_string`.
             '';
           };
         };
@@ -163,9 +174,11 @@ in
           database = {
             connection_string = lib.mkOption {
               type = lib.types.str;
-              default = "file:mediaapi.db";
+              example = "file:dendrite_mediaapi.db";
+              default = "";
               description = lib.mdDoc ''
-                Database for the Media API.
+                Database for the Media API. Do not use with
+                {option}`services.dendrite.settings.global.database.connection_string`.
               '';
             };
           };
@@ -180,18 +193,22 @@ in
         options.room_server.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:roomserver.db";
+            example = "file:dendrite_roomserver.db";
+            default = "";
             description = lib.mdDoc ''
-              Database for the Room Server.
+              Database for the Room Server. Do not use with
+              {option}`services.dendrite.settings.global.database.connection_string`.
             '';
           };
         };
         options.sync_api.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:syncserver.db";
+            example = "file:dendrite_syncapi.db";
+            default = "";
             description = lib.mdDoc ''
-              Database for the Sync API.
+              Database for the Sync API. Do not use with
+              {option}`services.dendrite.settings.global.database.connection_string`.
             '';
           };
         };
@@ -218,18 +235,11 @@ in
           account_database = {
             connection_string = lib.mkOption {
               type = lib.types.str;
-              default = "file:userapi_accounts.db";
+              example = "file:dendrite_userapi.db";
+              default = "";
               description = lib.mdDoc ''
-                Database for the User API, accounts.
-              '';
-            };
-          };
-          device_database = {
-            connection_string = lib.mkOption {
-              type = lib.types.str;
-              default = "file:userapi_devices.db";
-              description = lib.mdDoc ''
-                Database for the User API, devices.
+                Database for the User API, accounts. Do not use with
+                {option}`services.dendrite.settings.global.database.connection_string`.
               '';
             };
           };
@@ -238,9 +248,11 @@ in
           database = {
             connection_string = lib.mkOption {
               type = lib.types.str;
-              default = "file:mscs.db";
+              example = "file:dendrite_mscs.db";
+              default = "";
               description = lib.mdDoc ''
-                Database for exerimental MSC's.
+                Database for exerimental MSC's. Do not use with
+                {option}`services.dendrite.settings.global.database.connection_string`.
               '';
             };
           };
@@ -263,14 +275,44 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    assertions = [{
-      assertion = cfg.httpsPort != null -> (cfg.tlsCert != null && cfg.tlsKey != null);
-      message = ''
-        If Dendrite is configured to use https, tlsCert and tlsKey must be provided.
+    assertions = [
+      {
+        assertion = cfg.httpsPort != null -> (cfg.tlsCert != null && cfg.tlsKey != null);
+        message = ''
+          If Dendrite is configured to use https, tlsCert and tlsKey must be provided.
 
-        nix-shell -p dendrite --command "generate-keys --tls-cert server.crt --tls-key server.key"
-      '';
-    }];
+          nix-shell -p dendrite --command "generate-keys --tls-cert server.crt --tls-key server.key"
+        '';
+      }
+      {
+        assertion = let
+          globalConn = cfg.settings.global.database.connection_string;
+          apiConns = (map (api: cfg.settings."${api}".database.connection_string)
+            [ "federation_api"
+              "key_server"
+              "media_api"
+              "room_server"
+              "sync_api"
+              "mscs"
+            ]) ++ [ cfg.settings.user_api.account_database.connection_string ];
+        in globalConn == "" && builtins.all (x: x != "") apiConns
+           ||
+           globalConn != "" && builtins.all (x: x == "") apiConns;
+        message = ''
+          Either specify
+          services.dendrite.settings.global.database.connection_string
+          and none of the other database connection_string options, or
+          do not specify
+          services.dendrite.settings.global.database.connection_string
+          and specify all of the other database connection_string
+          options.
+        '';
+      }
+      {
+        assertion = ! lib.strings.hasPrefix "file:" cfg.settings.global.database.connection_string;
+        message = "Global database cannot be a SQLite database";
+      }
+    ];
 
     systemd.services.dendrite = {
       description = "Dendrite Matrix homeserver";
