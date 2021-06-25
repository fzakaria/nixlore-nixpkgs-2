From: "Guillaume Girol" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/tt-rss: fix eval
Date: Fri, 25 Jun 2021 20:38:26 +0000
Message-ID: <128141.patch.256af6b7422e@nixpkgs.nixlore.dev>
In-Reply-To: <128141@nixpkgs.nixlore.dev>
References: <128141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128141/commits/256af6b7422e99e7dba850718c0618905375c617
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/tt-rss.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 7a6dc5f0a4ef..ed13845915c4 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -568,7 +568,7 @@ let
 
     systemd.services = {
       phpfpm-tt-rss = mkIf (cfg.pool == "${poolName}") {
-        restartTriggers = [ tt-rss-config tt-rss ];
+        restartTriggers = [ tt-rss-config pkgs.tt-rss ];
       };
 
       tt-rss = {
