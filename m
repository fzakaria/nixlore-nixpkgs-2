From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/pixelfed: remove local ssl cert definitions Leftovers from testing, apologies!
Date: Tue, 13 Sep 2022 17:03:38 +0000
Message-ID: <191092.patch.19dc1f3f99ff@nixpkgs.nixlore.dev>
In-Reply-To: <191092@nixpkgs.nixlore.dev>
References: <191092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191092/commits/19dc1f3f99fffe180b28c98d8f2c92b2f117c787
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pixelfed.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index e45d8ee880a1..97a9cc8d41d9 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -67,7 +67,7 @@ in {
         MAX_ALBUM_LENGTH=4
 
         # Instance URL Configuration
-        APP_URL=https://127.0.0.1:8081
+        APP_URL=https://127.0.0.1
         APP_DOMAIN=127.0.0.1
         ADMIN_DOMAIN=127.0.0.1
         SESSION_DOMAIN=127.0.0.1
@@ -356,8 +356,6 @@ in {
               error_page 404 /index.php;
           '';
           forceSSL = true; # pixelfed requires ssl
-          sslCertificate = "/etc/nc-selfsigned.crt";
-	        sslCertificateKey = "/etc/nc-selfsigned.key";
         }
         (mkIf cfg.nginx.enableACME {
           enableACME = true;
