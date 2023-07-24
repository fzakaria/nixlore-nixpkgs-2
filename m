From: "Gianmarco Gargiulo" <me@gianmarco.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gogs: fix deprecations for 0.13.0
Date: Mon, 24 Jul 2023 19:43:26 +0000
Message-ID: <245233.patch.b34a51f5a7ec@nixpkgs.nixlore.dev>
In-Reply-To: <245233@nixpkgs.nixlore.dev>
References: <245233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245233/commits/b34a51f5a7ec2b7f57ed291fee7852f03634a409
X-GitHub-Login: gianmarcogg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed APP_NAME to BRAND_NAME, DB_TYPE to TYPE and PASSWD to PASSWORD.
---
 nixos/modules/services/misc/gogs.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
index fa172ed277dc..dabcdc486688 100644
--- a/nixos/modules/services/misc/gogs.nix
+++ b/nixos/modules/services/misc/gogs.nix
@@ -6,16 +6,16 @@ let
   cfg = config.services.gogs;
   opt = options.services.gogs;
   configFile = pkgs.writeText "app.ini" ''
-    APP_NAME = ${cfg.appName}
+    BRAND_NAME = ${cfg.appName}
     RUN_USER = ${cfg.user}
     RUN_MODE = prod
 
     [database]
-    DB_TYPE = ${cfg.database.type}
+    TYPE = ${cfg.database.type}
     HOST = ${cfg.database.host}:${toString cfg.database.port}
     NAME = ${cfg.database.name}
     USER = ${cfg.database.user}
-    PASSWD = #dbpass#
+    PASSWORD = #dbpass#
     PATH = ${cfg.database.path}
 
     [repository]
