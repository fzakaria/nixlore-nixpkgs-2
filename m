From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/mysql: add `dropInitialAnonymousUsers` option
Date: Wed, 16 Feb 2022 10:36:33 +0000
Message-ID: <160310.patch.d42b60fe42d8@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310/commits/d42b60fe42d809aaa5fa091706d44f6b5c628b9a
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 5fbe2b3adbd3..ddd207445d1c 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -152,6 +152,21 @@ in
         '';
       };
 
+      dropInitialAnonymousUsers = mkOption {
+        type = types.bool;
+        default = true;
+        example = false;
+        description = ''
+          By default, a MySQL installation has an anonymous user, allowing anyone
+          to log into MySQL without having to have a user account created for
+          them. This is intended only for testing. You should remove them
+          before moving into a production environment.
+
+          This option will drop anonymous users on the first run of MySQL server.
+          It won't affect users on existing servers.
+        '';
+      };
+
       initialDatabases = mkOption {
         type = types.listOf (types.submodule {
           options = {
@@ -426,6 +441,14 @@ in
               ) | ${cfg.package}/bin/mysql -u ${superUser} -N
             ''}
 
+            # https://github.com/twitter-forks/mysql/blob/master/scripts/mysql_secure_installation.sh#L157
+            ${optionalString cfg.dropInitialAnonymousUsers ''
+              echo "Removing anonymous users"
+              ( echo "DELETE FROM mysql.user WHERE User=''\'''\';"
+                echo "FLUSH PRIVILEGES;"
+              ) | ${cfg.package}/bin/mysql -u ${superUser} -N
+            ''}
+
             ${concatMapStrings (database: ''
               # Create initial databases
               if ! test -e "${cfg.dataDir}/${database.name}"; then
