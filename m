From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/mysql: add `dropInitialTestDatabase` option
Date: Wed, 16 Feb 2022 10:36:32 +0000
Message-ID: <160310.patch.1108334f7357@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310/commits/1108334f7357e4de81c2c600cbd5f022232870c8
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 9768d5a17f4e..5fbe2b3adbd3 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -138,6 +138,20 @@ in
         '';
       };
 
+      dropInitialTestDatabase = mkOption {
+        type = types.bool;
+        default = true;
+        example = false;
+        description = ''
+          By default, MySQL comes with a database named 'test' that anyone can
+          access. This is intended only for testing, and should be removed
+          before moving into a production environment.
+
+          This option will drop 'test' database on the first run of MySQL server.
+          It won't affect 'test' database on existing servers.
+        '';
+      };
+
       initialDatabases = mkOption {
         type = types.listOf (types.submodule {
           options = {
@@ -403,6 +417,15 @@ in
               echo "GRANT ALL PRIVILEGES ON *.* TO '${cfg.user}'@'localhost' WITH GRANT OPTION;"
             ) | ${cfg.package}/bin/mysql -u ${superUser} -N
 
+            # https://github.com/twitter-forks/mysql/blob/865aae5f23e2091e1316ca0e6c6651d57f786c76/scripts/mysql_secure_installation.sh#L178
+            ${optionalString cfg.dropInitialTestDatabase ''
+              echo "Dropping initial database 'test'"
+              ( echo "DROP DATABASE test;"
+                echo "DELETE FROM mysql.db WHERE Db='test' OR Db='test\\_%';"
+                echo "FLUSH PRIVILEGES;"
+              ) | ${cfg.package}/bin/mysql -u ${superUser} -N
+            ''}
+
             ${concatMapStrings (database: ''
               # Create initial databases
               if ! test -e "${cfg.dataDir}/${database.name}"; then
