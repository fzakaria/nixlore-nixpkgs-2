From: "Sam W" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pixelfed: fix broken try_files
Date: Fri, 02 Jun 2023 15:12:55 +0000
Message-ID: <235608.patch.ece61b5472d9@nixpkgs.nixlore.dev>
In-Reply-To: <235608@nixpkgs.nixlore.dev>
References: <235608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235608/commits/ece61b5472d9ffd3fba9d1bdbe1d29a57b7fbaf0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing $ to try files directive. This fixes pixelfed federation and search, amongst presumably many other things!

(cherry picked from commit 6ad72aa37e4bc086a0648682b25e43f85d0fe43e)
---
 nixos/modules/services/web-apps/pixelfed.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 58ac307fd1ed..430a368650ec 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -448,7 +448,7 @@ in {
         cfg.nginx
         {
           root = lib.mkForce "${pixelfed}/public/";
-          locations."/".tryFiles = "$uri $uri/ /index.php?query_string";
+          locations."/".tryFiles = "$uri $uri/ /index.php?$query_string";
           locations."/favicon.ico".extraConfig = ''
             access_log off; log_not_found off;
           '';
