From: "offbyone" <offbyone@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nextcloud: Update config.dbhost default value and description
Date: Fri, 07 Apr 2023 18:29:25 +0000
Message-ID: <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
In-Reply-To: <225196@nixpkgs.nixlore.dev>
References: <225196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225196/commits/ae95a74c3957edc4e6cd9241c7aafde0291a2044
X-GitHub-Login: offby0point5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 51aa595f1e84..de727574e31b 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -352,12 +352,15 @@ in {
       };
       dbhost = mkOption {
         type = types.nullOr types.str;
-        default = "localhost";
+        default = if cfg.database.createLocally then (if cfg.config.dbtype == "pgsql" then "/run/postgresql" else "localhost") else null;
+        defaultText = ''if config.services.nextcloud.database.createLocally
+          then (if config.services.nextcloud.config.dbtype == "pgsql" then "/run/postgresql"
+          else "localhost") else null'';
         description = lib.mdDoc ''
           Database host.
 
-          Note: for using Unix authentication with PostgreSQL, this should be
-          set to `/run/postgresql`.
+          Note: When using Unix authentication with PostgreSQL, this defaults to `/run/postgresql`.
+          When using MySQL, this defaults to `localhost`.
         '';
       };
       dbport = mkOption {
