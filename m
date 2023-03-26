From: "Felix Singer" <felix.singer@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/redmine: Allow using SQLite as database backend
Date: Sun, 26 Mar 2023 19:41:06 +0000
Message-ID: <223290.patch.cdd8bc1ba21b@nixpkgs.nixlore.dev>
In-Reply-To: <223290@nixpkgs.nixlore.dev>
References: <223290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223290/commits/cdd8bc1ba21bb11bd716c65d16dc2231a908a69b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felix.singer@secunet.com>
---
 nixos/modules/services/misc/redmine.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 58a595b5c76f..c5217270a282 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -12,12 +12,14 @@ let
   databaseYml = pkgs.writeText "database.yml" ''
     production:
       adapter: ${cfg.database.type}
-      database: ${cfg.database.name}
-      host: ${if (cfg.database.type == "postgresql" && cfg.database.socket != null) then cfg.database.socket else cfg.database.host}
-      port: ${toString cfg.database.port}
-      username: ${cfg.database.user}
-      password: #dbpass#
-      ${optionalString (cfg.database.type == "mysql2" && cfg.database.socket != null) "socket: ${cfg.database.socket}"}
+      database: ${if cfg.database.type == "sqlite3" then "${cfg.stateDir}/database.sqlite3" else cfg.database.name}
+      ${optionalString (cfg.database.type != "sqlite3") ''
+        host: ${if (cfg.database.type == "postgresql" && cfg.database.socket != null) then cfg.database.socket else cfg.database.host}
+        port: ${toString cfg.database.port}
+        username: ${cfg.database.user}
+        password: #dbpass#
+        ${optionalString (cfg.database.type == "mysql2" && cfg.database.socket != null) "socket: ${cfg.database.socket}"}
+      ''}
   '';
 
   configurationYml = format.generate "configuration.yml" cfg.settings;
@@ -148,7 +150,7 @@ in
 
       database = {
         type = mkOption {
-          type = types.enum [ "mysql2" "postgresql" ];
+          type = types.enum [ "mysql2" "postgresql" "sqlite3" ];
           example = "postgresql";
           default = "mysql2";
           description = lib.mdDoc "Database engine to use.";
@@ -264,9 +266,6 @@ in
   config = mkIf cfg.enable {
 
     assertions = [
-      { assertion = cfg.database.passwordFile != null || cfg.database.socket != null;
-        message = "one of services.redmine.database.socket or services.redmine.database.passwordFile must be set";
-      }
       { assertion = cfg.database.createLocally -> cfg.database.user == cfg.user;
         message = "services.redmine.database.user must be set to ${cfg.user} if services.redmine.database.createLocally is set true";
       }
