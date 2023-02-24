From: "Yurii Izorkin" <26877687+Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/gitea: add nginx configuration
Date: Fri, 24 Feb 2023 13:09:52 +0000
Message-ID: <218020.patch.9c53257217cd@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020/commits/9c53257217cd52db71d0cca8cd779f40c1f725e9
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <7258858+SuperSandro2000@users.noreply.github.com>
---
 nixos/modules/services/misc/gitea.nix | 181 ++++++++++++++++++++++++--
 1 file changed, 172 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index bc1462adfcdb..2733fa7c057a 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -12,6 +12,7 @@ let
   cfg = config.services.gitea;
   opt = options.services.gitea;
   exe = lib.getExe cfg.package;
+  nginx = config.services.nginx;
   pg = config.services.postgresql;
   useMysql = cfg.database.type == "mysql";
   usePostgresql = cfg.database.type == "postgres";
@@ -476,6 +477,34 @@ in
                 };
               };
 
+              # These are the upstream Gitea defaults which we we copied to be able to access them via the module system.
+              # https://docs.gitea.com/administration/config-cheat-sheet#picture-picture
+              picture = {
+                AVATAR_STORAGE_TYPE = lib.mkOption {
+                  type = lib.types.str;
+                  default = config.storage.STORAGE_TYPE;
+                  description = "Type of storage to use for user avatars.";
+                };
+
+                AVATAR_UPLOAD_PATH = lib.mkOption {
+                  type = lib.types.str;
+                  default = "avatars";
+                  description = "Path under which user avatars will be uploaded.";
+                };
+
+                REPOSITORY_AVATAR_STORAGE_TYPE = lib.mkOption {
+                  type = lib.types.str;
+                  default = config.storage.STORAGE_TYPE;
+                  description = "Type of storage to use for repository avatars.";
+                };
+
+                REPOSITORY_AVATAR_UPLOAD_PATH = lib.mkOption {
+                  type = lib.types.str;
+                  default = "repo-avatars";
+                  description = "Path under which repository avatars will be uploaded.";
+                };
+              };
+
               server = {
                 PROTOCOL = mkOption {
                   type = types.enum [
@@ -485,7 +514,8 @@ in
                     "http+unix"
                     "fcgi+unix"
                   ];
-                  default = "http";
+                  default = if cfg.configureNginx then "http+unix" else "http";
+                  defaultText = literalExpression ''if config.services.gitea.configureNginx then "http+unix" else "http"'';
                   description = ''Listen protocol. `+unix` means "over unix", not "in addition to."'';
                 };
 
@@ -518,8 +548,9 @@ in
 
                 STATIC_ROOT_PATH = mkOption {
                   type = types.either types.str types.path;
-                  default = cfg.package.data;
-                  defaultText = literalExpression "config.${opt.package}.data";
+                  default =
+                    if cfg.configureNginx then "${pkgs.compressDrvWeb cfg.package.data { }}" else "${cfg.package.data}";
+                  defaultText = literalExpression ''if config.services.gitea.configureNginx then ''${pkgs.compressDrvWeb config.services.gitea.package.data {}} else config.services.gitea.package.data'';
                   example = "/var/lib/gitea/data";
                   description = "Upper level of template and static files path.";
                 };
@@ -557,18 +588,49 @@ in
               session = {
                 COOKIE_SECURE = mkOption {
                   type = types.bool;
-                  default = false;
+                  default =
+                    if cfg.configureNginx then nginx.virtualHosts.${cfg.settings.server.DOMAIN}.forceSSL else false;
+                  defaultText = lib.literalExpression ''if config.services.gitea.configureNginx then config.services.nginx.virtualHosts.''${cfg.settings.server.DOMAIN}.forceSSL else false'';
                   description = ''
                     Marks session cookies as "secure" as a hint for browsers to only send
                     them via HTTPS. This option is recommend, if gitea is being served over HTTPS.
                   '';
                 };
               };
+
+              storage = {
+                STORAGE_TYPE = lib.mkOption {
+                  type = lib.types.enum [
+                    "local"
+                    "minio"
+                    "azureblob"
+                  ];
+                  default = "local";
+                  description = "Type of storage to use for uploaded blobs like attachments, avatars, archives or packages.";
+                };
+              };
             };
           }
         );
       };
 
+      configureNginx = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to configure Nginx as a reverse proxy.";
+      };
+
+      maxUploadSize = lib.mkOption {
+        type = lib.types.int;
+        # default taken from https://docs.gitea.com/administration/reverse-proxies?_highlight=nginx#nginx
+        default = 512;
+        description = ''
+          Maximum supported size for a file upload in MiB. Maximum HTTP body
+          size is set to this value for nginx. It affects attachment uploading,
+          form posting, package uploading and LFS pushing, etc.
+        '';
+      };
+
       extraConfig = mkOption {
         type = with types; nullOr str;
         default = null;
@@ -679,10 +741,15 @@ in
           ROOT = cfg.repositoryRoot;
         };
 
-        server = mkIf cfg.lfs.enable {
-          LFS_START_SERVER = true;
-          LFS_JWT_SECRET = "#lfsjwtsecret#";
-        };
+        server = mkMerge [
+          (mkIf cfg.configureNginx {
+            STATIC_URL_PREFIX = lib.mkDefault "/static";
+          })
+          (mkIf cfg.lfs.enable {
+            LFS_START_SERVER = true;
+            LFS_JWT_SECRET = "#lfsjwtsecret#";
+          })
+        ];
 
         session = {
           COOKIE_NAME = lib.mkDefault "session";
@@ -749,6 +816,97 @@ in
       ];
     };
 
+    services.nginx = lib.mkIf cfg.configureNginx {
+      enable = true;
+      upstreams = {
+        "gitea" = {
+          servers = {
+            ${
+              if (cfg.settings.server.PROTOCOL == "http+unix") then
+                "unix:${cfg.settings.server.HTTP_ADDR}"
+              else
+                "127.0.0.1:${toString cfg.httpPort}"
+            } =
+              {
+                fail_timeout = "0";
+              };
+          };
+        };
+      };
+      virtualHosts."${cfg.settings.server.DOMAIN}" = {
+        root = "${cfg.customDir}/public";
+        locations =
+          let
+            nginxCommonHeaders =
+              lib.optionalString nginx.virtualHosts.${cfg.settings.server.DOMAIN}.forceSSL ''
+                more_set_headers "Strict-Transport-Security: max-age=31536000";
+              ''
+              +
+                lib.optionalString
+                  (
+                    nginx.virtualHosts.${cfg.settings.server.DOMAIN}.quic
+                    && nginx.virtualHosts.${cfg.settings.server.DOMAIN}.http3
+                  )
+                  ''
+                    more_set_headers 'Alt-Svc: h3=":$server_port"; ma=604800';
+                  '';
+          in
+          {
+            "/" = {
+              priority = 100;
+              tryFiles = "$uri @gitea";
+              extraConfig = nginxCommonHeaders;
+            };
+
+            "^~ /avatars/" = lib.mkIf (cfg.settings.picture.AVATAR_STORAGE_TYPE == "local") {
+              alias = "${cfg.stateDir}/data/${cfg.settings.picture.AVATAR_UPLOAD_PATH}/";
+              priority = 200;
+              tryFiles = "$uri =404";
+              extraConfig =
+                ''
+                  default_type "image";
+                  more_set_headers "Cache-Control: public, max-age=604800, must-revalidate";
+                ''
+                + nginxCommonHeaders;
+            };
+
+            "^~ /repo-avatars/" = lib.mkIf (cfg.settings.picture.REPOSITORY_AVATAR_STORAGE_TYPE == "local") {
+              alias = "${cfg.stateDir}/data/${cfg.settings.picture.REPOSITORY_AVATAR_UPLOAD_PATH}/";
+              priority = 210;
+              tryFiles = "$uri =404";
+              extraConfig =
+                ''
+                  default_type "image";
+                  more_set_headers "Cache-Control: public, max-age=604800, must-revalidate";
+                ''
+                + nginxCommonHeaders;
+            };
+
+            "^~ ${cfg.settings.server.STATIC_URL_PREFIX}/assets/" = {
+              alias = "${cfg.settings.server.STATIC_ROOT_PATH}/public/assets/";
+              priority = 220;
+              tryFiles = "$uri =404";
+              extraConfig =
+                ''
+                  more_set_headers "Cache-Control: public, max-age=604800, must-revalidate";
+                ''
+                + nginxCommonHeaders;
+            };
+
+            "@gitea" = {
+              priority = 300;
+              proxyPass = "http://gitea";
+              recommendedProxySettings = true;
+              extraConfig =
+                ''
+                  client_max_body_size ${toString cfg.maxUploadSize}M;
+                ''
+                + nginxCommonHeaders;
+            };
+          };
+      };
+    };
+
     systemd.tmpfiles.rules =
       [
         "d '${cfg.dump.backupDir}' 0750 ${cfg.user} ${cfg.group} - -"
@@ -757,6 +915,7 @@ in
         "z '${cfg.repositoryRoot}' 0750 ${cfg.user} ${cfg.group} - -"
         "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
         "d '${cfg.stateDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
+        "d '${cfg.customDir}/public' 0750 ${cfg.user} ${cfg.group} - -"
         "d '${cfg.customDir}' 0750 ${cfg.user} ${cfg.group} - -"
         "d '${cfg.customDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
         "d '${cfg.stateDir}/data' 0750 ${cfg.user} ${cfg.group} - -"
@@ -766,6 +925,7 @@ in
         "z '${cfg.stateDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
         "z '${cfg.customDir}' 0750 ${cfg.user} ${cfg.group} - -"
         "z '${cfg.customDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
+        "z '${cfg.customDir}/public' 0750 ${cfg.user} ${cfg.group} - -"
         "z '${cfg.stateDir}/data' 0750 ${cfg.user} ${cfg.group} - -"
         "z '${cfg.stateDir}/log' 0750 ${cfg.user} ${cfg.group} - -"
 
@@ -902,6 +1062,7 @@ in
         # Proc filesystem
         ProcSubset = "pid";
         ProtectProc = "invisible";
+        ReadOnlyPaths = [ "${cfg.customDir}/public" ];
         # Access write directories
         ReadWritePaths = [
           cfg.customDir
@@ -970,7 +1131,9 @@ in
     };
 
     users.groups = mkIf (cfg.group == "gitea") {
-      gitea = { };
+      gitea = {
+        members = lib.optional cfg.configureNginx nginx.user;
+      };
     };
 
     warnings =
