From: "nyanotech" <nyanotechnology@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniflux: remove adminCredentialsFile
Date: Sat, 19 Dec 2020 00:19:39 +0000
Message-ID: <107180.patch.7e678d4b97e7@nixpkgs.nixlore.dev>
In-Reply-To: <107180@nixpkgs.nixlore.dev>
References: <107180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107180/commits/7e678d4b97e7d2db966d065e7cb78ac6a7ae178d
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  about 6 months ago, upstream added the ability to load these variables from a
  file directly, via ADMIN_USERNAME_FILE and ADMIN_PASSWORD_FILE
---
 nixos/modules/services/web-apps/miniflux.nix | 28 +++++---------------
 1 file changed, 6 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 304712d0efc3..b35c7cd52a09 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -9,11 +9,6 @@ let
   dbHost = "localhost";
   dbName = "miniflux";
 
-  defaultCredentials = pkgs.writeText "miniflux-admin-credentials" ''
-    ADMIN_USERNAME=admin
-    ADMIN_PASSWORD=password
-  '';
-
   pgsu = "${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser}";
   pgbin = "${config.services.postgresql.package}/bin";
   preStart = pkgs.writeScript "miniflux-pre-start" ''
@@ -48,27 +43,16 @@ in
           for documentation on the supported values.
         '';
       };
-
-      adminCredentialsFile = mkOption  {
-        type = types.nullOr types.path;
-        default = null;
-        description = ''
-          File containing the ADMIN_USERNAME, default is "admin", and
-          ADMIN_PASSWORD (length >= 6), default is "password"; in the format of
-          an EnvironmentFile=, as described by systemd.exec(5).
-        '';
-        example = "/etc/nixos/miniflux-admin-credentials";
-      };
     };
   };
 
   config = mkIf cfg.enable {
 
-    services.miniflux.config =  {
+    services.miniflux.config = {
       LISTEN_ADDR = mkDefault "localhost:8080";
       DATABASE_URL = "postgresql://${dbUser}:${dbPassword}@${dbHost}/${dbName}?sslmode=disable";
       RUN_MIGRATIONS = "1";
-      CREATE_ADMIN = "1";
+      CREATE_ADMIN = mkDefault "1";
     };
 
     services.postgresql.enable = true;
@@ -85,12 +69,12 @@ in
         DynamicUser = true;
         RuntimeDirectory = "miniflux";
         RuntimeDirectoryMode = "0700";
-        EnvironmentFile = if cfg.adminCredentialsFile == null
-        then defaultCredentials
-        else cfg.adminCredentialsFile;
       };
 
-      environment = cfg.config;
+      environment = {
+        ADMIN_USERNAME = mkIf (!(cfg.config ? ADMIN_USERNAME_FILE)) "admin";
+        ADMIN_PASSWORD = mkIf (!(cfg.config ? ADMIN_PASSWORD_FILE)) "password";
+      } // cfg.config;
     };
     environment.systemPackages = [ pkgs.miniflux ];
   };
