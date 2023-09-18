From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixos/freshrss: use postgresql ensure options in test
Date: Mon, 18 Sep 2023 20:04:45 +0000
Message-ID: <255961.patch.f79aae326761@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/f79aae3267619bf2527cfc4caa128e77d3f605ea
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/tests/freshrss-pgsql.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/freshrss-pgsql.nix b/nixos/tests/freshrss-pgsql.nix
index 055bd51ed43d..e9393c0567e8 100644
--- a/nixos/tests/freshrss-pgsql.nix
+++ b/nixos/tests/freshrss-pgsql.nix
@@ -1,4 +1,6 @@
-import ./make-test-python.nix ({ lib, pkgs, ... }: {
+import ./make-test-python.nix ({ lib, pkgs, ... }: let
+  dbPasswordFile = pkgs.writeText "db-password" "db-secret";
+in {
   name = "freshrss";
   meta.maintainers = with lib.maintainers; [ etu stunkymonkey ];
 
@@ -12,24 +14,24 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
         type = "pgsql";
         port = 5432;
         user = "freshrss";
-        passFile = pkgs.writeText "db-password" "db-secret";
+        passFile = dbPasswordFile;
       };
     };
 
     services.postgresql = {
       enable = true;
-      ensureDatabases = [ "freshrss" ];
+      ensureDatabases = [
+        {
+          name = "freshrss";
+          owner = "freshrss";
+        }
+      ];
       ensureUsers = [
         {
           name = "freshrss";
-          ensurePermissions = {
-            "DATABASE freshrss" = "ALL PRIVILEGES";
-          };
+          passwordFile = dbPasswordFile;
         }
       ];
-      initialScript = pkgs.writeText "postgresql-password" ''
-        CREATE ROLE freshrss WITH LOGIN PASSWORD 'db-secret' CREATEDB;
-      '';
     };
 
     systemd.services."freshrss-config" = {
