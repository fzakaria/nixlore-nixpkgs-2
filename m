From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] nixos/nextcloud: fix nginx config to allow copy/move-operations again
Date: Sat, 07 Nov 2020 17:07:24 +0000
Message-ID: <103093.patch.0d474ee1aede@nixpkgs.nixlore.dev>
In-Reply-To: <103093@nixpkgs.nixlore.dev>
References: <103093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103093/commits/0d474ee1aede39c1fa5dc82a6cc0d531cb1cd741
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 609c4f497dbc36ae5380e14b8a752d39030330bb)
---
 nixos/modules/services/web-apps/nextcloud.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index e258c79dcd46..da30366e63b2 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -570,20 +570,19 @@ in {
                   fastcgi_read_timeout 120s;
                 '';
               };
-              "~ \\.(?:css|js|svg|gif|map)$".extraConfig = ''
+              "~ \\.(?:css|js|woff2?|svg|gif|map)$".extraConfig = ''
                 try_files $uri /index.php$request_uri;
                 expires 6M;
                 access_log off;
               '';
-              "~ \\.woff2?$".extraConfig = ''
-                try_files $uri /index.php$request_uri;
-                expires 7d;
-                access_log off;
-              '';
               "~ ^\\/(?:updater|ocs-provider|ocm-provider)(?:$|\\/)".extraConfig = ''
                 try_files $uri/ =404;
                 index index.php;
               '';
+              "~ \\.(?:png|html|ttf|ico|jpg|jpeg|bcmap|mp4|webm)$".extraConfig = ''
+                try_files $uri /index.php$request_uri;
+                access_log off;
+              '';
             };
             extraConfig = ''
               index index.php index.html /index.php$request_uri;
