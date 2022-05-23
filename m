From: "Antoine Martin" <antoine@alarsyo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: use PHP 8 avoiding broken 2FA app
Date: Mon, 23 May 2022 20:21:30 +0000
Message-ID: <174181.patch.576b037f7803@nixpkgs.nixlore.dev>
In-Reply-To: <174181@nixpkgs.nixlore.dev>
References: <174181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174181/commits/576b037f780310fce6addf1153c3fa2423482335
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3f0b60006cc992856061a16d9dc5bcf4ab20cfa)
---
 nixos/modules/services/web-apps/nextcloud.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index a58e8aa3abd8..1d5ec5594f79 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -633,8 +633,13 @@ in {
 
       services.nextcloud.phpPackage =
         if versionOlder cfg.package.version "21" then pkgs.php74
-        else if versionOlder cfg.package.version "24" then pkgs.php80
-        else pkgs.php81;
+        # FIXME: Use PHP 8.1 with Nextcloud 24 and higher, once issues like this one are fixed:
+        #
+        # https://github.com/nextcloud/twofactor_totp/issues/1192
+        #
+        # else if versionOlder cfg.package.version "24" then pkgs.php80
+        # else pkgs.php81;
+        else pkgs.php80;
     }
 
     { assertions = [
