From: "Matthew Planchard" <msplanchard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.http_proxy_connect_module: 2020.07.24 -> 2021-11-19
Date: Tue, 01 Feb 2022 18:21:38 +0000
Message-ID: <157731.patch.1851f7f5b5b6@nixpkgs.nixlore.dev>
In-Reply-To: <157731@nixpkgs.nixlore.dev>
References: <157731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157731/commits/1851f7f5b5b6a5b671755a8949de9a84c271bddf
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 1d89fd8d9752..b8ab71b31f1e 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -7,8 +7,8 @@ let
       name = "http_proxy_connect_module_generic";
       owner = "chobits";
       repo = "ngx_http_proxy_connect_module";
-      rev = "96ae4e06381f821218f368ad0ba964f87cbe0266";
-      sha256 = "1nc7z31i7x9dzp67kzgvs34hs6ps749y26wcpi3wf5mm63i803rh";
+      rev = "6dce7204426255f3fde5ec7a71a43454c6e9ca84";
+      sha256 = "xdGX55I6O9giJAMocuJMZVGC5O7/fpMPhJBxPJrNEFg=";
     };
 
     patches = [
@@ -137,6 +137,10 @@ in
     supports = with lib.versions; version: major version == "1" && minor version == "19";
   };
 
+  http_proxy_connect_module_v20 = http_proxy_connect_module_generic "proxy_connect_rewrite_1018" // {
+    supports = with lib.versions; version: major version == "1" && minor version == "20";
+  };
+
   ipscrub = {
     src = fetchFromGitHub {
       name = "ipscrub";
