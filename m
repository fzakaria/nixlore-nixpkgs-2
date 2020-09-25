From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] nixos/nextcloud: update nginx config
Date: Fri, 25 Sep 2020 22:33:33 +0000
Message-ID: <98809.patch.eb8080d979b5@nixpkgs.nixlore.dev>
In-Reply-To: <98809@nixpkgs.nixlore.dev>
References: <98809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98809/commits/eb8080d979b5d3271468a0287ca893a60e9de16a
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch ensures that latest Nextcloud works flawlessly again on our
`nginx`. The new config is mostly based on upstream recommendations
(again)[1]:

* Trying to access internals now results in a 404.
* All `.php`-routes get properly resolved now.
* Removed 404/403 handling from `nginx` as the app itself takes care of
  this. Also, this breaks the `/ocs`-API.
* `.woff2?`-files expire later than other assets like images.

Closes #95293

[1] https://docs.nextcloud.com/server/latest/admin_manual/installation/nginx.html

(cherry picked from commit 42f6244899d1ef8839c6e0c0a9340e1334d40264)
---
 nixos/modules/services/web-apps/nextcloud.nix | 68 +++++++++----------
 1 file changed, 33 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index fc84889b0217..88977a65bd7e 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -527,36 +527,40 @@ in {
                 '';
               };
               "/" = {
-                priority = 200;
-                extraConfig = "rewrite ^ /index.php;";
+                priority = 900;
+                extraConfig = "try_files $uri $uri/ /index.php$request_uri;";
               };
               "~ ^/store-apps" = {
                 priority = 201;
                 extraConfig = "root ${cfg.home};";
               };
-              "= /.well-known/carddav" = {
+              "^~ /.well-known" = {
                 priority = 210;
-                extraConfig = "return 301 $scheme://$host/remote.php/dav;";
-              };
-              "= /.well-known/caldav" = {
-                priority = 210;
-                extraConfig = "return 301 $scheme://$host/remote.php/dav;";
-              };
-              "~ ^\\/(?:build|tests|config|lib|3rdparty|templates|data)\\/" = {
-                priority = 300;
-                extraConfig = "deny all;";
-              };
-              "~ ^\\/(?:\\.|autotest|occ|issue|indie|db_|console)" = {
-                priority = 300;
-                extraConfig = "deny all;";
+                extraConfig = ''
+                  location = /.well-known/carddav {
+                    return 301 $scheme://$host/remote.php/dav;
+                  }
+                  location = /.well-known/caldav {
+                    return 301 $scheme://$host/remote.php/dav;
+                  }
+                  try_files $uri $uri/ =404;
+                '';
               };
-              "~ ^\\/(?:index|remote|public|cron|core/ajax\\/update|status|ocs\\/v[12]|updater\\/.+|ocs-provider\\/.+|ocm-provider\\/.+)\\.php(?:$|\\/)" = {
+              "~ ^/(?:build|tests|config|lib|3rdparty|templates|data)(?:$|/)".extraConfig = ''
+                return 404;
+              '';
+              "~ ^/(?:\\.|autotest|occ|issue|indie|db_|console)".extraConfig = ''
+                return 404;
+              '';
+              "~ \\.php(?:$|/)" = {
                 priority = 500;
                 extraConfig = ''
                   include ${config.services.nginx.package}/conf/fastcgi.conf;
-                  fastcgi_split_path_info ^(.+\.php)(\\/.*)$;
+                  fastcgi_split_path_info ^(.+?\.php)(\\/.*)$;
+                  set $path_info $fastcgi_path_info;
                   try_files $fastcgi_script_name =404;
-                  fastcgi_param PATH_INFO $fastcgi_path_info;
+                  fastcgi_param PATH_INFO $path_info;
+                  fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
                   fastcgi_param HTTPS ${if cfg.https then "on" else "off"};
                   fastcgi_param modHeadersAvailable true;
                   fastcgi_param front_controller_active true;
@@ -566,28 +570,24 @@ in {
                   fastcgi_read_timeout 120s;
                 '';
               };
-              "~ ^\\/(?:updater|ocs-provider|ocm-provider)(?:$|\\/)".extraConfig = ''
-                try_files $uri/ =404;
-                index index.php;
-              '';
-              "~ \\.(?:css|js|woff2?|svg|gif)$".extraConfig = ''
+              "~ \\.(?:css|js|svg|gif|map)$".extraConfig = ''
                 try_files $uri /index.php$request_uri;
-                add_header Cache-Control "public, max-age=15778463";
-                add_header X-Content-Type-Options nosniff;
-                add_header X-XSS-Protection "1; mode=block";
-                add_header X-Robots-Tag none;
-                add_header X-Download-Options noopen;
-                add_header X-Permitted-Cross-Domain-Policies none;
-                add_header X-Frame-Options sameorigin;
-                add_header Referrer-Policy no-referrer;
+                expires 6M;
                 access_log off;
               '';
-              "~ \\.(?:png|html|ttf|ico|jpg|jpeg|bcmap|mp4|webm)$".extraConfig = ''
+              "~ \\.woff2?$".extraConfig = ''
                 try_files $uri /index.php$request_uri;
+                expires 7d;
                 access_log off;
               '';
+              "~ ^\\/(?:updater|ocs-provider|ocm-provider)(?:$|\\/)".extraConfig = ''
+                try_files $uri/ =404;
+                index index.php;
+              '';
             };
             extraConfig = ''
+              index index.php index.html /index.php$request_uri;
+              expires 1m;
               add_header X-Content-Type-Options nosniff;
               add_header X-XSS-Protection "1; mode=block";
               add_header X-Robots-Tag none;
@@ -596,8 +596,6 @@ in {
               add_header X-Frame-Options sameorigin;
               add_header Referrer-Policy no-referrer;
               add_header Strict-Transport-Security "max-age=15552000; includeSubDomains" always;
-              error_page 403 /core/templates/403.php;
-              error_page 404 /core/templates/404.php;
               client_max_body_size ${cfg.maxUploadSize};
               fastcgi_buffers 64 4K;
               fastcgi_hide_header X-Powered-By;
