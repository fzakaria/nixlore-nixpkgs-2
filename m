From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] fix zammad service
Date: Tue, 01 Feb 2022 12:36:33 +0000
Message-ID: <157693.patch.34e0a1a1f13a@nixpkgs.nixlore.dev>
In-Reply-To: <157693@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693/commits/34e0a1a1f13a2d81ffb9a9030dd25f67c3d60006
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/zammad.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 3b4780ad3232..1ceb2f2dd20d 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -149,6 +149,7 @@ in {
         cp -r --no-preserve=owner ${cfg.package}/* ${cfg.dataDir}
         chmod -R +w ${cfg.dataDir}
         export DATABASE_URL="postgresql://${cfg.dbUsername}:$PGPASSWORD@localhost:${toString(config.services.postgresql.port)}/${cfg.dbName}";
+        pushd ${cfg.dataDir}
         if [ `${config.services.postgresql.package}/bin/psql \
                   --host localhost \
                   --port ${toString(config.services.postgresql.port)} \
@@ -159,16 +160,19 @@ in {
                             WHERE s.nspname NOT IN ('pg_catalog', 'pg_toast', 'information_schema') \
                               AND s.nspname NOT LIKE 'pg_temp%';" | sed -n 3p` -eq 0 ]; then
           echo "Initialize database"
-          ${cfg.dataDir}/bin/rake db:migrate
-          ${cfg.dataDir}/bin/rake db:seed
+          ./bin/rake --no-system db:migrate
+          ./bin/rake --no-system db:seed
         else
           echo "Migrate database"
-          ${cfg.dataDir}/bin/rake db:migrate
+          ./bin/rake --no-system db:migrate
         fi
+        popd
         echo "Done"
       '';
 
       serviceConfig = serviceConfig // {
+        # loading all the gems takes a long time
+        TimeoutStartSec=600;
         ExecStart = pkgs.writeShellScript "zammad-web-start" ''
           set -eu
           export DATABASE_URL="postgresql://${cfg.dbUsername}:$PGPASSWORD@localhost:${toString(config.services.postgresql.port)}/${cfg.dbName}"
