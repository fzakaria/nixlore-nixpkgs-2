From: "Curtis Jiang" <jqqqqqqqqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: fix default listen port options
Date: Tue, 15 Nov 2022 15:14:19 +0000
Message-ID: <201329.patch.f7bed8cd4498@nixpkgs.nixlore.dev>
In-Reply-To: <201329@nixpkgs.nixlore.dev>
References: <201329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201329/commits/f7bed8cd449852a75fa46cb42fd1d18f096c7b1d
X-GitHub-Login: jqqqqqqqqqq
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
 
