From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/gitea: sort settings alphabetically
Date: Fri, 24 Feb 2023 13:09:51 +0000
Message-ID: <218020.patch.0656554b79da@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020/commits/0656554b79da1e80ee43ae3e0c3d1cb14412c019
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 44 +++++++++++++--------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 160e777f1f80..bc1462adfcdb 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -629,6 +629,10 @@ in
         );
       in
       {
+        camo = mkIf (cfg.camoHmacKeyFile != null) {
+          HMAC_KEY = "#hmackey#";
+        };
+
         "cron.update_checker".ENABLED = lib.mkDefault false;
 
         database = mkMerge [
@@ -653,6 +657,24 @@ in
           })
         ];
 
+        lfs = mkIf cfg.lfs.enable {
+          PATH = cfg.lfs.contentDir;
+        };
+
+        mailer = mkIf (cfg.mailerPasswordFile != null) {
+          PASSWD = "#mailerpass#";
+        };
+
+        metrics = mkIf (cfg.metricsTokenFile != null) {
+          TOKEN = "#metricstoken#";
+        };
+
+        oauth2 = {
+          JWT_SECRET = "#oauth2jwtsecret#";
+        };
+
+        packages.CHUNKED_UPLOAD_PATH = "${cfg.stateDir}/tmp/package-upload";
+
         repository = {
           ROOT = cfg.repositoryRoot;
         };
@@ -662,10 +684,6 @@ in
           LFS_JWT_SECRET = "#lfsjwtsecret#";
         };
 
-        camo = mkIf (cfg.camoHmacKeyFile != null) {
-          HMAC_KEY = "#hmackey#";
-        };
-
         session = {
           COOKIE_NAME = lib.mkDefault "session";
         };
@@ -694,24 +712,6 @@ in
           })
         ]);
 
-        mailer = mkIf (cfg.mailerPasswordFile != null) {
-          PASSWD = "#mailerpass#";
-        };
-
-        metrics = mkIf (cfg.metricsTokenFile != null) {
-          TOKEN = "#metricstoken#";
-        };
-
-        oauth2 = {
-          JWT_SECRET = "#oauth2jwtsecret#";
-        };
-
-        lfs = mkIf cfg.lfs.enable {
-          PATH = cfg.lfs.contentDir;
-        };
-
-        packages.CHUNKED_UPLOAD_PATH = "${cfg.stateDir}/tmp/package-upload";
-
         storage = mkMerge [
           (mkIf (cfg.minioAccessKeyId != null) {
             MINIO_ACCESS_KEY_ID = "#minioaccesskeyid#";
