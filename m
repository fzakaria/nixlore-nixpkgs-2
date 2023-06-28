From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limesurvey: enable createLocally with postgres
Date: Wed, 28 Jun 2023 12:47:21 +0000
Message-ID: <240331.patch.134ff06f1d5e@nixpkgs.nixlore.dev>
In-Reply-To: <240331@nixpkgs.nixlore.dev>
References: <240331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240331/commits/134ff06f1d5eb89e4790c67fef4b9ac08fc3ac9f
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/limesurvey.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 920e6928ef5c..3b4e3a74b89d 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -171,9 +171,6 @@ in
   config = mkIf cfg.enable {
 
     assertions = [
-      { assertion = cfg.database.createLocally -> cfg.database.type == "mysql";
-        message = "services.limesurvey.createLocally is currently only supported for database type 'mysql'";
-      }
       { assertion = cfg.database.createLocally -> cfg.database.user == user;
         message = "services.limesurvey.database.user must be set to ${user} if services.limesurvey.database.createLocally is set true";
       }
@@ -224,6 +221,16 @@ in
       ];
     };
 
+    services.postgresql = mkIf pgsqlLocal {
+      enable = true;
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        { name = cfg.database.user;
+          ensurePermissions = { "DATABASE ${cfg.database.name}" = "ALL PRIVILEGES"; };
+        }
+      ];
+    };
+
     services.phpfpm.pools.limesurvey = {
       inherit user group;
       phpPackage = pkgs.php81;
