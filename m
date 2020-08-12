From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: run config test as nginx user
Date: Wed, 12 Aug 2020 10:51:59 +0000
Message-ID: <95249.patch.87b7527ef50d@nixpkgs.nixlore.dev>
In-Reply-To: <95249@nixpkgs.nixlore.dev>
References: <95249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95249/commits/87b7527ef50dcac842ceff8992c2560c6bf7b401
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise this changes ownership of /var/cache/nginx/ to nobody
which makes the normal execution fail.
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 4c4b7f39e6bb..6e0d60a110d1 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -761,7 +761,7 @@ in
       serviceConfig.TimeoutSec = 60;
       script = ''
         if /run/current-system/systemd/bin/systemctl -q is-active nginx.service ; then
-          ${execCommand} -t && \
+          ${execCommand} -g "user ${cfg.user} ${cfg.group};" -t && \
             /run/current-system/systemd/bin/systemctl reload nginx.service
         fi
       '';
