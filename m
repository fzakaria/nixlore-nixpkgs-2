From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mattermost: allow to use another host for pgsql
Date: Thu, 30 Jun 2022 19:52:30 +0000
Message-ID: <179745.patch.02347d9f06ac@nixpkgs.nixlore.dev>
In-Reply-To: <179745@nixpkgs.nixlore.dev>
References: <179745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179745/commits/02347d9f06ac12b212084975c0e8081aba920c6c
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/mattermost.nix  | 54 ++++++++++++-------
 nixos/tests/mattermost.nix                    |  1 +
 2 files changed, 37 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 2901f307dc5a..11f7054403be 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -6,24 +6,24 @@ let
 
   cfg = config.services.mattermost;
 
-  database = "postgres://${cfg.localDatabaseUser}:${cfg.localDatabasePassword}@localhost:5432/${cfg.localDatabaseName}?sslmode=disable&connect_timeout=10";
+  database = "postgres://${cfg.databaseUser}:${cfg.databasePassword}@${cfg.databaseHost}:${toString cfg.databasePort}/${cfg.databaseName}?sslmode=disable&connect_timeout=10";
 
   postgresPackage = config.services.postgresql.package;
 
   createDb = {
     statePath ? cfg.statePath,
-    localDatabaseUser ? cfg.localDatabaseUser,
-    localDatabasePassword ? cfg.localDatabasePassword,
-    localDatabaseName ? cfg.localDatabaseName,
+    databaseUser ? cfg.databaseUser,
+    databasePassword ? cfg.databasePassword,
+    databaseName ? cfg.databaseName,
     useSudo ? true
   }: ''
     if ! test -e ${escapeShellArg "${statePath}/.db-created"}; then
       ${lib.optionalString useSudo "${pkgs.sudo}/bin/sudo -u ${escapeShellArg config.services.postgresql.superUser} \\"}
         ${postgresPackage}/bin/psql postgres -c \
-          "CREATE ROLE ${localDatabaseUser} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${localDatabasePassword}'"
+          "CREATE ROLE ${databaseUser} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${databasePassword}'"
       ${lib.optionalString useSudo "${pkgs.sudo}/bin/sudo -u ${escapeShellArg config.services.postgresql.superUser} \\"}
         ${postgresPackage}/bin/createdb \
-          --owner ${escapeShellArg localDatabaseUser} ${escapeShellArg localDatabaseName}
+          --owner ${escapeShellArg databaseUser} ${escapeShellArg databaseName}
       touch ${escapeShellArg "${statePath}/.db-created"}
     fi
   '';
@@ -185,35 +185,53 @@ in
         '';
       };
 
-      localDatabaseCreate = mkOption {
+      databaseCreate = mkOption {
         type = types.bool;
-        default = true;
+        default = cfg.databaseHost == "localhost";
+        defaultText = ''
+          config.services.mattermost.databaseHost == "localhost"
+        '';
         description = ''
           Create a local PostgreSQL database for Mattermost automatically.
         '';
       };
 
-      localDatabaseName = mkOption {
+      databaseName = mkOption {
         type = types.str;
         default = "mattermost";
         description = ''
-          Local Mattermost database name.
+          Mattermost database name.
         '';
       };
 
-      localDatabaseUser = mkOption {
+      databaseUser = mkOption {
         type = types.str;
         default = "mattermost";
         description = ''
-          Local Mattermost database username.
+          Mattermost database username.
+        '';
+      };
+
+      databasePassword = mkOption {
+        type = types.str;
+        description = ''
+          Password for Mattermost database user.
         '';
       };
 
-      localDatabasePassword = mkOption {
+      databaseHost = mkOption {
         type = types.str;
-        default = "mmpgsecret";
+        default = "localhost";
+        description = ''
+          Mattermost database host.
+        '';
+      };
+
+      databasePort = mkOption {
+        type = types.int;
+        default = 5432;
         description = ''
-          Password for local Mattermost database user.
+          Mattermost database port.
         '';
       };
 
@@ -268,7 +286,7 @@ in
         mattermost.gid = config.ids.gids.mattermost;
       };
 
-      services.postgresql.enable = cfg.localDatabaseCreate;
+      services.postgresql.enable = cfg.databaseCreate;
 
       # The systemd service will fail to execute the preStart hook
       # if the WorkingDirectory does not exist
@@ -302,7 +320,7 @@ in
 
           rm -f "${cfg.statePath}/config/config.json"
           echo "$new_config" > "${cfg.statePath}/config/config.json"
-        '' + lib.optionalString cfg.localDatabaseCreate (createDb {}) + ''
+        '' + lib.optionalString cfg.databaseCreate (createDb {}) + ''
           # Don't change permissions recursively on the data, current, and symlinked directories (see ln -sf command above).
           # This dramatically decreases startup times for installations with a lot of files.
           find . -maxdepth 1 -not -name data -not -name client -not -name templates -not -name i18n -not -name fonts -not -name bin -not -name . \
@@ -322,7 +340,7 @@ in
           RestartSec = "10";
           LimitNOFILE = "49152";
         };
-        unitConfig.JoinsNamespaceOf = mkIf cfg.localDatabaseCreate "postgresql.service";
+        unitConfig.JoinsNamespaceOf = mkIf cfg.databaseCreate "postgresql.service";
       };
     })
     (mkIf cfg.matterircd.enable {
diff --git a/nixos/tests/mattermost.nix b/nixos/tests/mattermost.nix
index 49b418d9fff7..11abc58d9b7f 100644
--- a/nixos/tests/mattermost.nix
+++ b/nixos/tests/mattermost.nix
@@ -20,6 +20,7 @@ let
         inherit siteName;
         listenAddress = "0.0.0.0:${port}";
         siteUrl = url;
+        databasePassword = "test_db";
         extraConfig = {
           SupportSettings.AboutLink = "https://nixos.org";
         };
