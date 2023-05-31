From: "Sam W" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pixelfed: fix broken try_files
Date: Wed, 31 May 2023 07:21:08 +0000
Message-ID: <235143.patch.6ad72aa37e4b@nixpkgs.nixlore.dev>
In-Reply-To: <235143@nixpkgs.nixlore.dev>
References: <235143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235143/commits/6ad72aa37e4bc086a0648682b25e43f85d0fe43e
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing $ to try files directive. This fixes pixelfed federation and search, amongst presumably many other things!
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
