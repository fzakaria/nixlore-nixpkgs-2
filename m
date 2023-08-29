From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Tue, 29 Aug 2023 03:01:51 +0000
Message-ID: <252071.patch.6f6283bdf56e@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071/commits/6f6283bdf56e2a716b75dc29c7fb40d414e8549e
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 0acaf0fd00a67..b93eeba72068e 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -158,6 +158,24 @@ in
               '';
             };
 
+            ensureRoles = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              description = lib.mdDoc ''
+                Roles to ensure for the user, specified as a list of strings.
+
+                For more information on how to specify the role, see the
+                [GRANT syntax](https://www.postgresql.org/docs/current/sql-grant.html).
+                The attributes are used as `GRANT ''${role}.
+              '';
+              example = literalExpression ''
+                [
+                  "pg_read_all_data"
+                  "pg_write_all_data"
+                ]
+              '';
+            };
+
             ensurePermissions = mkOption {
               type = types.attrsOf types.str;
               default = {};
@@ -565,7 +583,11 @@ in
               )
               cfg.ensureUsers
             }
-          '';
+          '' + concatMapStrings (user: let
+            userRoles = concatStringsSep "," user.ensureRoles;
+          in ''
+            $PSQL -tAc 'GRANT "${userRoles}" TO "${user.name}"'
+          '') (filter (user: length user.ensureRoles != 0) cfg.ensureUsers);
 
         serviceConfig = mkMerge [
           { ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
