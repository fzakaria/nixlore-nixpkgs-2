From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/grocy: add new option to configure http security headers
Date: Tue, 26 Jan 2021 14:36:11 +0000
Message-ID: <110860.patch.9bbd8e204d82@nixpkgs.nixlore.dev>
In-Reply-To: <110860@nixpkgs.nixlore.dev>
References: <110860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110860/commits/9bbd8e204d82666495f3809baca87d580ceefc44
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/grocy.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
index be2de638dd96..4cff4c2c1078 100644
--- a/nixos/modules/services/web-apps/grocy.nix
+++ b/nixos/modules/services/web-apps/grocy.nix
@@ -24,6 +24,19 @@ in {
       '';
     };
 
+    nginx.securityHeaders = mkOption {
+      type = types.str;
+      default = ''
+        add_header Referrer-Policy no-referrer;
+        add_header X-Content-Type-Options nosniff;
+        add_header X-Frame-Options	sameorigin;
+        add_header X-XSS-Protection	"1; mode=block";
+      '';
+      description = ''
+        A list of HTTP Security Headers that will be included into the grocy vhost.
+      '';
+    };
+
     phpfpm.settings = mkOption {
       type = with types; attrsOf (oneOf [ int str bool ]);
       default = {
@@ -136,12 +149,14 @@ in {
         { root = "${pkgs.grocy}/public";
           locations."/".extraConfig = ''
             rewrite ^ /index.php;
+            ${cfg.nginx.securityHeaders}
           '';
           locations."~ \\.php$".extraConfig = ''
             fastcgi_split_path_info ^(.+\.php)(/.+)$;
             fastcgi_pass unix:${config.services.phpfpm.pools.grocy.socket};
             include ${config.services.nginx.package}/conf/fastcgi.conf;
             include ${config.services.nginx.package}/conf/fastcgi_params;
+            ${cfg.nginx.securityHeaders}
           '';
           locations."~ \\.(js|css|ttf|woff2?|png|jpe?g|svg)$".extraConfig = ''
             add_header Cache-Control "public, max-age=15778463";
@@ -150,11 +165,12 @@ in {
             add_header X-Robots-Tag none;
             add_header X-Download-Options noopen;
             add_header X-Permitted-Cross-Domain-Policies none;
-            add_header Referrer-Policy no-referrer;
+            ${cfg.nginx.securityHeaders}
             access_log off;
           '';
           extraConfig = ''
             try_files $uri /index.php;
+            ${cfg.nginx.securityHeaders}
           '';
         }
         (mkIf cfg.nginx.enableSSL {
