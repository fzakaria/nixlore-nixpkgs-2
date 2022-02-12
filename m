From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/matomo: add options for database creation
Date: Sat, 12 Feb 2022 11:08:19 +0000
Message-ID: <159509.patch.cb98a5b7cf2f@nixpkgs.nixlore.dev>
In-Reply-To: <159509@nixpkgs.nixlore.dev>
References: <159509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159509/commits/cb98a5b7cf2feb40aba861723bc4e40792157ad8
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/matomo.nix | 27 ++++++++++++++++++++++
 nixos/tests/matomo.nix                     |  5 +---
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 5133a8c411d8..3a02cd1504e9 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -122,6 +122,23 @@ in {
           If this is set to null (the default), no nginx virtualHost will be configured.
         '';
       };
+
+      database.createLocally = mkOption {
+        type = types.bool;
+        default = false;
+        example = true;
+        description = ''
+          Create local MariaDB database for Matomo.
+        '';
+      };
+
+      database.name = mkOption {
+        type = types.str;
+        default = "matomo";
+        description = ''
+          MariaDB database name for Matomo.
+        '';
+      };
     };
   };
 
@@ -326,6 +343,16 @@ in {
         '';
       }];
     };
+
+    services.mysql = mkIf cfg.database.createLocally {
+      enable = true;
+      package = mkDefault pkgs.mariadb;
+      settings.mysqld.max_allowed_packet = mkDefault "64M";
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        { name = user; ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; }; }
+      ];
+    };
   };
 
   meta = {
diff --git a/nixos/tests/matomo.nix b/nixos/tests/matomo.nix
index f6b0845749cd..c60cbe38b387 100644
--- a/nixos/tests/matomo.nix
+++ b/nixos/tests/matomo.nix
@@ -15,10 +15,7 @@ let
           forceSSL = false;
           enableACME = false;
         };
-      };
-      services.mysql = {
-        enable = true;
-        package = pkgs.mariadb;
+        mariaDB = true;
       };
       services.nginx.enable = true;
     };
