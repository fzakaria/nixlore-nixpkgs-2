From: "Curtis Jiang" <jqqqqqqqqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nixos/nginx: fix default listen port options
Date: Wed, 16 Nov 2022 03:47:46 +0000
Message-ID: <201440.patch.582374b0cb0f@nixpkgs.nixlore.dev>
In-Reply-To: <201440@nixpkgs.nixlore.dev>
References: <201440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201440/commits/582374b0cb0f7eec34635a3c30961cbc3e2d5f41
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 850df015b4b3..12afc23592ba 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -198,8 +198,8 @@ let
 
       ${optionalString cfg.statusPage ''
         server {
-          listen ${cfg.defaultHTTPListenPort};
-          ${optionalString enableIPv6 "listen [::]:${cfg.defaultHTTPListenPort};" }
+          listen ${toString cfg.defaultHTTPListenPort};
+          ${optionalString enableIPv6 "listen [::]:${toString cfg.defaultHTTPListenPort};" }
 
           server_name localhost;
 
