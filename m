From: "Valentin Conrad" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud: remove expires header
Date: Fri, 23 Jul 2021 10:33:30 +0000
Message-ID: <131219.patch.6a09c14a330e@nixpkgs.nixlore.dev>
In-Reply-To: <131219@nixpkgs.nixlore.dev>
References: <131219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131219/commits/6a09c14a330ea43cbeb64cad5bd90937de663185
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nextcloud default nginx config did not include the expires config
see: https://docs.nextcloud.com/server/latest/admin_manual/installation/nginx.html

(cherry picked from commit ceef268c4b8cca80bd8c9b73bc2b323be13e0970)
---
 nixos/modules/services/web-apps/nextcloud.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index bb8ea5ab6e0a..c4a31c481aeb 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -701,7 +701,6 @@ in {
         };
         extraConfig = ''
           index index.php index.html /index.php$request_uri;
-          expires 1m;
           add_header X-Content-Type-Options nosniff;
           add_header X-XSS-Protection "1; mode=block";
           add_header X-Robots-Tag none;
