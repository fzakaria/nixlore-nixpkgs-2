From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxModules.http_proxy_connect_module_v{18,19}: drop old broken modules
Date: Mon, 25 Sep 2023 21:03:33 +0000
Message-ID: <257336.patch.c8a23dd80726@nixpkgs.nixlore.dev>
In-Reply-To: <257336@nixpkgs.nixlore.dev>
References: <257336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257336/commits/c8a23dd80726d9e3683262378739b43f45581916
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

THe modules are failing assertions when are built against `nginx`
versions in `nixpkgs`.
---
 pkgs/servers/http/nginx/modules.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index b330e17ac55d..bff697703757 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -304,14 +304,6 @@ let self = {
     };
   };
 
-  http_proxy_connect_module_v18 = http_proxy_connect_module_generic "proxy_connect_rewrite_1018" // {
-    supports = with lib.versions; version: major version == "1" && minor version == "18";
-  };
-
-  http_proxy_connect_module_v19 = http_proxy_connect_module_generic "proxy_connect_rewrite_1018" // {
-    supports = with lib.versions; version: major version == "1" && minor version == "19";
-  };
-
   http_proxy_connect_module_v24 = http_proxy_connect_module_generic "proxy_connect_rewrite_102101" // {
     supports = with lib.versions; version: major version == "1" && minor version == "24";
   };
