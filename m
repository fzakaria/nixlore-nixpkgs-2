From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/invidious: use system user
Date: Sun, 30 Jan 2022 09:04:44 +0000
Message-ID: <157376.patch.e637dc876de5@nixpkgs.nixlore.dev>
In-Reply-To: <157376@nixpkgs.nixlore.dev>
References: <157376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157376/commits/e637dc876de5439c7cd22ae410d124080ad8b379
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a dynamic user created by systemd does not work reliably.

Fixes #157361.
---
 nixos/modules/services/web-apps/invidious.nix | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 10b30bf1fd1d..2ef82bd5ea37 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -29,7 +29,7 @@ let
 
       serviceConfig = {
         RestartSec = "2s";
-        DynamicUser = true;
+        User = cfg.user;
 
         CapabilityBoundingSet = "";
         PrivateDevices = true;
@@ -68,6 +68,15 @@ let
       assertion = cfg.database.host != null -> cfg.database.passwordFile != null;
       message = "If database host isn't null, database password needs to be set";
     }];
+
+    users = lib.mkIf (cfg.user == "invidious") {
+      users.invidious = {
+        home = "/var/empty";
+        group = "invidious";
+        isSystemUser = true;
+      };
+      groups.invidious = {};
+    };
   };
 
   # Settings necessary for running with an automatically managed local database
@@ -84,10 +93,10 @@ let
           "DATABASE ${cfg.settings.db.dbname}" = "ALL PRIVILEGES";
         };
       };
-      # This is only needed because the unix user invidious isn't the same as
+      # This is only needed because the unix user isn't the same as
       # the database user. This tells postgres to map one to the other.
       identMap = ''
-        invidious invidious ${cfg.settings.db.user}
+        invidious ${cfg.user} ${cfg.settings.db.user}
       '';
       # And this specifically enables peer authentication for only this
       # database, which allows passwordless authentication over the postgres
@@ -107,18 +116,13 @@ let
         psql ${cfg.settings.db.dbname} ${cfg.settings.db.user} -c "TRUNCATE TABLE videos"
       '';
       serviceConfig = {
-        DynamicUser = true;
-        User = "invidious";
+        User = cfg.user;
       };
     };
 
     systemd.services.invidious = {
       requires = [ "postgresql.service" ];
       after = [ "postgresql.service" ];
-
-      serviceConfig = {
-        User = "invidious";
-      };
     };
   };
 
@@ -155,6 +159,12 @@ in
       description = "The Invidious package to use.";
     };
 
+    user = lib.mkOption {
+      type = types.str;
+      default = "invidious";
+      description = "The user Invidious should run as.";
+    };
+
     settings = lib.mkOption {
       type = settingsFormat.type;
       default = { };
