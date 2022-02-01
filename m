From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] zammad: fix module/test
Date: Tue, 01 Feb 2022 12:36:31 +0000
Message-ID: <157693.patch.e7aba931e2c5@nixpkgs.nixlore.dev>
In-Reply-To: <157693@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693/commits/e7aba931e2c5f1e716f80f9c7911c0712e26ec28
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/zammad.nix | 2 +-
 nixos/tests/zammad/default.nix                | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index a742d19233c1..3b4780ad3232 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -120,7 +120,7 @@ in {
       serviceConfig.EnvironmentFile = cfg.secretsFile;
       script = ''
         echo "Setting password for database '${cfg.dbName}' and user '${cfg.dbUsername}'"
-        ${pkgs.utillinux}/bin/runuser -u ${config.services.postgresql.superUser} -- \
+        ${pkgs.util-linux}/bin/runuser -u ${config.services.postgresql.superUser} -- \
           ${config.services.postgresql.package}/bin/psql \
             -c "ALTER ROLE ${cfg.dbUsername} WITH PASSWORD '$PGPASSWORD'"
         mkdir -p ${cfg.dataDir}
diff --git a/nixos/tests/zammad/default.nix b/nixos/tests/zammad/default.nix
index 53b7ef0e30c5..47560794bac9 100644
--- a/nixos/tests/zammad/default.nix
+++ b/nixos/tests/zammad/default.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix (
+import ../make-test-python.nix (
   { lib, ... }:
 
     {
