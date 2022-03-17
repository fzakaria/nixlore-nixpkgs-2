From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: Add support for caddy webserver
Date: Thu, 17 Mar 2022 10:02:37 +0000
Message-ID: <164565.patch.1e0386f3030d@nixpkgs.nixlore.dev>
In-Reply-To: <164565@nixpkgs.nixlore.dev>
References: <164565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164565/commits/1e0386f3030d671b7300abb253e07f9ee264fb1c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |   9 +
 .../manual/release-notes/rl-2205.section.md   |   4 +
 nixos/modules/services/web-apps/nextcloud.nix | 270 +++++++++++-------
 nixos/tests/nextcloud/basic.nix               |   5 +-
 nixos/tests/nextcloud/default.nix             |  15 +-
 .../nextcloud/with-mysql-and-memcached.nix    |   3 +-
 .../nextcloud/with-postgresql-and-redis.nix   |   3 +-
 7 files changed, 193 insertions(+), 116 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index d91bad8042dc..af3132e4dc76 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1182,6 +1182,15 @@
           </listitem>
         </itemizedlist>
       </listitem>
+      <listitem>
+        <para>
+          The nextcloud module now offers the ability to select a
+          different webserver backend via
+          <link xlink:href="options.html#opt-services.nextcloud.webserver"><literal>services.nextcloud.webserver</literal></link>.
+          Currently <literal>nginx</literal> and
+          <literal>caddy</literal> are supported.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 2e01297f15fa..871d64116271 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -442,6 +442,10 @@ In addition to numerous new and upgraded packages, this release has the followin
   * Legacy options have been mapped to the corresponding options under under [nix.settings](options.html#opt-nix.settings) but may be deprecated in the future.
   * [nix.buildMachines.publicHostKey](options.html#opt-nix.buildMachines.publicHostKey) has been added.
 
+- The nextcloud module now offers the ability to select a different webserver
+  backend via [`services.nextcloud.webserver`](options.html#opt-services.nextcloud.webserver).
+  Currently `nginx` and `caddy` are supported.
+
 - The `writers.writePyPy2`/`writers.writePyPy3` and corresponding `writers.writePyPy2Bin`/`writers.writePyPy3Bin` convenience functions to create executable Python 2/3 scripts using the PyPy interpreter were added.
 
 - Some improvements have been made to the `hadoop` module:
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index b32220a5e579..4c65d3930ab0 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -5,6 +5,7 @@ with lib;
 let
   cfg = config.services.nextcloud;
   fpm = config.services.phpfpm.pools.nextcloud;
+  webserver = config.services.${cfg.webserver};
 
   inherit (cfg) datadir;
 
@@ -506,6 +507,16 @@ in {
       '';
     };
 
+    webserver = mkOption {
+      type = types.enum [ "nginx" "caddy" ];
+      default = "nginx";
+      description = ''
+        Whether to use nginx or caddy for virtual host management.
+        Further nginx configuration can be done by adapting <literal>services.nginx.virtualHosts.&lt;name&gt;</literal>.
+        See <xref linkend="opt-services.nginx.virtualHosts"/> for further information.
+      '';
+    };
+
     nginx.recommendedHttpHeaders = mkOption {
       type = types.bool;
       default = true;
@@ -795,8 +806,8 @@ in {
             PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
           };
           settings = mapAttrs (name: mkDefault) {
-            "listen.owner" = config.services.nginx.user;
-            "listen.group" = config.services.nginx.group;
+            "listen.owner" = webserver.user;
+            "listen.group" = webserver.group;
           } // cfg.poolSettings;
           extraConfig = cfg.poolConfig;
         };
@@ -807,124 +818,169 @@ in {
         group = "nextcloud";
         isSystemUser = true;
       };
-      users.groups.nextcloud.members = [ "nextcloud" config.services.nginx.user ];
+      users.groups.nextcloud.members = [ "nextcloud" webserver.user ];
 
       environment.systemPackages = [ occ ];
 
-      services.nginx.enable = mkDefault true;
-
-      services.nginx.virtualHosts.${cfg.hostName} = {
-        root = cfg.package;
-        locations = {
-          "= /robots.txt" = {
-            priority = 100;
-            extraConfig = ''
-              allow all;
-              log_not_found off;
-              access_log off;
-            '';
-          };
-          "= /" = {
-            priority = 100;
+      # Webserver configuration
+
+      services = {
+
+        nginx = lib.mkIf (cfg.webserver == "nginx") {
+          enable = mkDefault true;
+          virtualHosts.${cfg.hostName} = {
+            root = cfg.package;
+            locations = {
+              "= /robots.txt" = {
+                priority = 100;
+                extraConfig = ''
+                  allow all;
+                  log_not_found off;
+                  access_log off;
+                '';
+              };
+              "= /" = {
+                priority = 100;
+                extraConfig = ''
+                  if ( $http_user_agent ~ ^DavClnt ) {
+                    return 302 /remote.php/webdav/$is_args$args;
+                  }
+                '';
+              };
+              "/" = {
+                priority = 900;
+                extraConfig = "rewrite ^ /index.php;";
+              };
+              "~ ^/store-apps" = {
+                priority = 201;
+                extraConfig = "root ${cfg.home};";
+              };
+              "~ ^/nix-apps" = {
+                priority = 201;
+                extraConfig = "root ${cfg.home};";
+              };
+              "^~ /.well-known" = {
+                priority = 210;
+                extraConfig = ''
+                  absolute_redirect off;
+                  location = /.well-known/carddav {
+                    return 301 /remote.php/dav;
+                  }
+                  location = /.well-known/caldav {
+                    return 301 /remote.php/dav;
+                  }
+                  location ~ ^/\.well-known/(?!acme-challenge|pki-validation) {
+                    return 301 /index.php$request_uri;
+                  }
+                  try_files $uri $uri/ =404;
+                '';
+              };
+              "~ ^/(?:build|tests|config|lib|3rdparty|templates|data)(?:$|/)".extraConfig = ''
+                return 404;
+              '';
+              "~ ^/(?:\\.(?!well-known)|autotest|occ|issue|indie|db_|console)".extraConfig = ''
+                return 404;
+              '';
+              "~ ^\\/(?:index|remote|public|cron|core\\/ajax\\/update|status|ocs\\/v[12]|updater\\/.+|oc[ms]-provider\\/.+|.+\\/richdocumentscode\\/proxy)\\.php(?:$|\\/)" = {
+                priority = 500;
+                extraConfig = ''
+                  include ${config.services.nginx.package}/conf/fastcgi.conf;
+                  fastcgi_split_path_info ^(.+?\.php)(\\/.*)$;
+                  set $path_info $fastcgi_path_info;
+                  try_files $fastcgi_script_name =404;
+                  fastcgi_param PATH_INFO $path_info;
+                  fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
+                  fastcgi_param HTTPS ${if cfg.https then "on" else "off"};
+                  fastcgi_param modHeadersAvailable true;
+                  fastcgi_param front_controller_active true;
+                  fastcgi_pass unix:${fpm.socket};
+                  fastcgi_intercept_errors on;
+                  fastcgi_request_buffering off;
+                  fastcgi_read_timeout 120s;
+                '';
+              };
+              "~ \\.(?:css|js|woff2?|svg|gif|map)$".extraConfig = ''
+                try_files $uri /index.php$request_uri;
+                expires 6M;
+                access_log off;
+              '';
+              "~ ^\\/(?:updater|ocs-provider|ocm-provider)(?:$|\\/)".extraConfig = ''
+                try_files $uri/ =404;
+                index index.php;
+              '';
+              "~ \\.(?:png|html|ttf|ico|jpg|jpeg|bcmap|mp4|webm)$".extraConfig = ''
+                try_files $uri /index.php$request_uri;
+                access_log off;
+              '';
+            };
             extraConfig = ''
-              if ( $http_user_agent ~ ^DavClnt ) {
-                return 302 /remote.php/webdav/$is_args$args;
-              }
+              index index.php index.html /index.php$request_uri;
+              ${optionalString (cfg.nginx.recommendedHttpHeaders) ''
+                add_header X-Content-Type-Options nosniff;
+                add_header X-XSS-Protection "1; mode=block";
+                add_header X-Robots-Tag none;
+                add_header X-Download-Options noopen;
+                add_header X-Permitted-Cross-Domain-Policies none;
+                add_header X-Frame-Options sameorigin;
+                add_header Referrer-Policy no-referrer;
+                add_header Strict-Transport-Security "max-age=15552000; includeSubDomains" always;
+              ''}
+              client_max_body_size ${cfg.maxUploadSize};
+              fastcgi_buffers 64 4K;
+              fastcgi_hide_header X-Powered-By;
+              gzip on;
+              gzip_vary on;
+              gzip_comp_level 4;
+              gzip_min_length 256;
+              gzip_proxied expired no-cache no-store private no_last_modified no_etag auth;
+              gzip_types application/atom+xml application/javascript application/json application/ld+json application/manifest+json application/rss+xml application/vnd.geo+json application/vnd.ms-fontobject application/x-font-ttf application/x-web-app-manifest+json application/xhtml+xml application/xml font/opentype image/bmp image/svg+xml image/x-icon text/cache-manifest text/css text/plain text/vcard text/vnd.rim.location.xloc text/vtt text/x-component text/x-cross-domain-policy;
+
+              ${optionalString cfg.webfinger ''
+                rewrite ^/.well-known/host-meta /public.php?service=host-meta last;
+                rewrite ^/.well-known/host-meta.json /public.php?service=host-meta-json last;
+              ''}
             '';
           };
-          "/" = {
-            priority = 900;
-            extraConfig = "rewrite ^ /index.php;";
-          };
-          "~ ^/store-apps" = {
-            priority = 201;
-            extraConfig = "root ${cfg.home};";
-          };
-          "~ ^/nix-apps" = {
-            priority = 201;
-            extraConfig = "root ${cfg.home};";
-          };
-          "^~ /.well-known" = {
-            priority = 210;
+        };
+
+        caddy = lib.mkIf (cfg.webserver == "caddy") {
+          enable = mkDefault true;
+          virtualHosts."${if cfg.https then "https" else "http"}://${cfg.hostName}" = {
             extraConfig = ''
-              absolute_redirect off;
-              location = /.well-known/carddav {
-                return 301 /remote.php/dav;
+              root * ${cfg.package}
+              file_server
+
+              php_fastcgi unix/${fpm.socket} {
+                env font_controller_active true
               }
-              location = /.well-known/caldav {
-                return 301 /remote.php/dav;
+
+              header {
+                # enable HSTS
+                Strict-Transport-Security max-age=31536000;
               }
-              location ~ ^/\.well-known/(?!acme-challenge|pki-validation) {
-                return 301 /index.php$request_uri;
+
+              redir /.well-known/carddav /remote.php/dav 301
+              redir /.well-known/caldav /remote.php/dav 301
+
+              # .htaccess / data / config / ... shouldn't be accessible from outside
+              @forbidden {
+                path    /.htaccess
+                path    /data/*
+                path    /config/*
+                path    /db_structure
+                path    /.xml
+                path    /README
+                path    /3rdparty/*
+                path    /lib/*
+                path    /templates/*
+                path    /occ
+                path    /console.php
               }
-              try_files $uri $uri/ =404;
-            '';
-          };
-          "~ ^/(?:build|tests|config|lib|3rdparty|templates|data)(?:$|/)".extraConfig = ''
-            return 404;
-          '';
-          "~ ^/(?:\\.(?!well-known)|autotest|occ|issue|indie|db_|console)".extraConfig = ''
-            return 404;
-          '';
-          "~ ^\\/(?:index|remote|public|cron|core\\/ajax\\/update|status|ocs\\/v[12]|updater\\/.+|oc[ms]-provider\\/.+|.+\\/richdocumentscode\\/proxy)\\.php(?:$|\\/)" = {
-            priority = 500;
-            extraConfig = ''
-              include ${config.services.nginx.package}/conf/fastcgi.conf;
-              fastcgi_split_path_info ^(.+?\.php)(\\/.*)$;
-              set $path_info $fastcgi_path_info;
-              try_files $fastcgi_script_name =404;
-              fastcgi_param PATH_INFO $path_info;
-              fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
-              fastcgi_param HTTPS ${if cfg.https then "on" else "off"};
-              fastcgi_param modHeadersAvailable true;
-              fastcgi_param front_controller_active true;
-              fastcgi_pass unix:${fpm.socket};
-              fastcgi_intercept_errors on;
-              fastcgi_request_buffering off;
-              fastcgi_read_timeout 120s;
+
+              respond @forbidden 404
             '';
           };
-          "~ \\.(?:css|js|woff2?|svg|gif|map)$".extraConfig = ''
-            try_files $uri /index.php$request_uri;
-            expires 6M;
-            access_log off;
-          '';
-          "~ ^\\/(?:updater|ocs-provider|ocm-provider)(?:$|\\/)".extraConfig = ''
-            try_files $uri/ =404;
-            index index.php;
-          '';
-          "~ \\.(?:png|html|ttf|ico|jpg|jpeg|bcmap|mp4|webm)$".extraConfig = ''
-            try_files $uri /index.php$request_uri;
-            access_log off;
-          '';
         };
-        extraConfig = ''
-          index index.php index.html /index.php$request_uri;
-          ${optionalString (cfg.nginx.recommendedHttpHeaders) ''
-            add_header X-Content-Type-Options nosniff;
-            add_header X-XSS-Protection "1; mode=block";
-            add_header X-Robots-Tag none;
-            add_header X-Download-Options noopen;
-            add_header X-Permitted-Cross-Domain-Policies none;
-            add_header X-Frame-Options sameorigin;
-            add_header Referrer-Policy no-referrer;
-            add_header Strict-Transport-Security "max-age=15552000; includeSubDomains" always;
-          ''}
-          client_max_body_size ${cfg.maxUploadSize};
-          fastcgi_buffers 64 4K;
-          fastcgi_hide_header X-Powered-By;
-          gzip on;
-          gzip_vary on;
-          gzip_comp_level 4;
-          gzip_min_length 256;
-          gzip_proxied expired no-cache no-store private no_last_modified no_etag auth;
-          gzip_types application/atom+xml application/javascript application/json application/ld+json application/manifest+json application/rss+xml application/vnd.geo+json application/vnd.ms-fontobject application/x-font-ttf application/x-web-app-manifest+json application/xhtml+xml application/xml font/opentype image/bmp image/svg+xml image/x-icon text/cache-manifest text/css text/plain text/vcard text/vnd.rim.location.xloc text/vtt text/x-component text/x-cross-domain-policy;
-
-          ${optionalString cfg.webfinger ''
-            rewrite ^/.well-known/host-meta /public.php?service=host-meta last;
-            rewrite ^/.well-known/host-meta.json /public.php?service=host-meta-json last;
-          ''}
-        '';
       };
     }
   ]);
diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
index eb37470a4c7b..7fa116232495 100644
--- a/nixos/tests/nextcloud/basic.nix
+++ b/nixos/tests/nextcloud/basic.nix
@@ -1,4 +1,4 @@
-args@{ pkgs, nextcloudVersion ? 22, ... }:
+args@{ pkgs, nextcloudVersion ? 22, webserver ? "nginx", ... }:
 
 (import ../make-test-python.nix ({ pkgs, ...}: let
   adminpass = "notproduction";
@@ -34,13 +34,14 @@ in {
       networking.firewall.allowedTCPPorts = [ 80 ];
 
       systemd.tmpfiles.rules = [
-        "d /var/lib/nextcloud-data 0750 nextcloud nginx - -"
+        "d /var/lib/nextcloud-data 0750 nextcloud ${webserver} - -"
       ];
 
       services.nextcloud = {
         enable = true;
         datadir = "/var/lib/nextcloud-data";
         hostName = "nextcloud";
+        webserver = webserver;
         config = {
           # Don't inherit adminuser since "root" is supposed to be the default
           adminpassFile = "${pkgs.writeText "adminpass" adminpass}"; # Don't try this at home!
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index b7b1c5c66002..39a3049a8472 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -5,17 +5,22 @@
 
 with pkgs.lib;
 
-foldl
-  (matrix: ver: matrix // {
-    "basic${toString ver}" = import ./basic.nix { inherit system pkgs; nextcloudVersion = ver; };
+forEach [ 22 23 ] (ver:
+  forEach [ "nginx" "caddy" ] (webserver: {
+    "basic${toString ver}" = import ./basic.nix {
+      inherit system pkgs;
+      nextcloudVersion = ver;
+      webserver = webserver;
+    };
     "with-postgresql-and-redis${toString ver}" = import ./with-postgresql-and-redis.nix {
       inherit system pkgs;
       nextcloudVersion = ver;
+      webserver = webserver;
     };
     "with-mysql-and-memcached${toString ver}" = import ./with-mysql-and-memcached.nix {
       inherit system pkgs;
       nextcloudVersion = ver;
+      webserver = webserver;
     };
   })
-{ }
-  [ 22 23 ]
+)
diff --git a/nixos/tests/nextcloud/with-mysql-and-memcached.nix b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
index 891001e30b23..ae48c49bb959 100644
--- a/nixos/tests/nextcloud/with-mysql-and-memcached.nix
+++ b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
@@ -1,4 +1,4 @@
-args@{ pkgs, nextcloudVersion ? 22, ... }:
+args@{ pkgs, nextcloudVersion ? 22, webserver ? "nginx", ... }:
 
 (import ../make-test-python.nix ({ pkgs, ...}: let
   adminpass = "hunter2";
@@ -20,6 +20,7 @@ in {
         enable = true;
         hostName = "nextcloud";
         https = true;
+        webserver = webserver;
         package = pkgs.${"nextcloud" + (toString nextcloudVersion)};
         caching = {
           apcu = true;
diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
index 36a69fda505b..110574671cbb 100644
--- a/nixos/tests/nextcloud/with-postgresql-and-redis.nix
+++ b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
@@ -1,4 +1,4 @@
-args@{ pkgs, nextcloudVersion ? 22, ... }:
+args@{ pkgs, nextcloudVersion ? 22, webserver ? "nginx", ... }:
 
 (import ../make-test-python.nix ({ pkgs, ...}: let
   adminpass = "hunter2";
@@ -20,6 +20,7 @@ in {
         enable = true;
         hostName = "nextcloud";
         package = pkgs.${"nextcloud" + (toString nextcloudVersion)};
+        webserver = webserver;
         caching = {
           apcu = false;
           redis = true;
