From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/dendrite: change database defaults
Date: Sun, 15 May 2022 10:15:05 +0000
Message-ID: <173131.patch.09218c25f8b3@nixpkgs.nixlore.dev>
In-Reply-To: <173131@nixpkgs.nixlore.dev>
References: <173131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173131/commits/09218c25f8b37bcdfbcb426124ff97f9370d471a
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The currently defined default database connstrings are of type SQLite and thus are in conflict with the recommended (see https://github.com/matrix-org/dendrite#requirements) practice of using postgresql. See https://matrix-org.github.io/dendrite/installation/database.

Therefore, for a postgresql setup, one currently has to manually override all of those individually. This is especially relevant in case of a single database setup (the recommended and typical use case), where only a single global connstring is required to be set overall, and none of these need to even be part of the config, see https://github.com/matrix-org/dendrite/blob/main/dendrite-sample.monolith.yaml#L39.

Also, add an example global connstring for said single database postgresql setup, as given in the above sample config.
---
 nixos/modules/services/misc/dendrite.nix | 27 ++++++++++++++++--------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/dendrite.nix b/nixos/modules/services/misc/dendrite.nix
index ac5df9951b3f..203c05e8311f 100644
--- a/nixos/modules/services/misc/dendrite.nix
+++ b/nixos/modules/services/misc/dendrite.nix
@@ -109,11 +109,20 @@ in
               numbers and email addresses
             '';
           };
+          database.connection_string = lib.mkOption {
+            type = lib.types.str;
+            example = "postgres://user:password@hostname/database?sslmode=disable";
+            description = ''
+              Global database connection pool, for postgresql monolith deployments only.
+              If this is set, you can omit all the other database connection strings.
+              For postgresql polylith or SQLite deployments, you must configure those instead of this one. 
+            '';
+          };
         };
         options.app_service_api.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:federationapi.db";
+            example = "file:federationapi.db";
             description = ''
               Database for the Appservice API.
             '';
@@ -132,7 +141,7 @@ in
         options.federation_api.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:federationapi.db";
+            example = "file:federationapi.db";
             description = ''
               Database for the Federation API.
             '';
@@ -141,7 +150,7 @@ in
         options.key_server.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:keyserver.db";
+            example = "file:keyserver.db";
             description = ''
               Database for the Key Server (for end-to-end encryption).
             '';
@@ -151,7 +160,7 @@ in
           database = {
             connection_string = lib.mkOption {
               type = lib.types.str;
-              default = "file:mediaapi.db";
+              example = "file:mediaapi.db";
               description = ''
                 Database for the Media API.
               '';
@@ -168,7 +177,7 @@ in
         options.room_server.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:roomserver.db";
+            example = "file:roomserver.db";
             description = ''
               Database for the Room Server.
             '';
@@ -177,7 +186,7 @@ in
         options.sync_api.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            default = "file:syncserver.db";
+            example = "file:syncserver.db";
             description = ''
               Database for the Sync API.
             '';
@@ -187,7 +196,7 @@ in
           account_database = {
             connection_string = lib.mkOption {
               type = lib.types.str;
-              default = "file:userapi_accounts.db";
+              example = "file:userapi_accounts.db";
               description = ''
                 Database for the User API, accounts.
               '';
@@ -196,7 +205,7 @@ in
           device_database = {
             connection_string = lib.mkOption {
               type = lib.types.str;
-              default = "file:userapi_devices.db";
+              example = "file:userapi_devices.db";
               description = ''
                 Database for the User API, devices.
               '';
@@ -207,7 +216,7 @@ in
           database = {
             connection_string = lib.mkOption {
               type = lib.types.str;
-              default = "file:mscs.db";
+              example = "file:mscs.db";
               description = ''
                 Database for exerimental MSC's.
               '';
