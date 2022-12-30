From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginx.modules: update pagespeed to unstable version to fix build against nginx 1.23
Date: Fri, 30 Dec 2022 02:09:03 +0000
Message-ID: <208304.patch.ac6b32fc8e3b@nixpkgs.nixlore.dev>
In-Reply-To: <208304@nixpkgs.nixlore.dev>
References: <208304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208304/commits/ac6b32fc8e3b5edda9cd138966aff7db2224139e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 7c3e6255c403..77a27449bfc3 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -391,8 +391,9 @@ let self = {
         name = "pagespeed";
         owner = "pagespeed";
         repo = "ngx_pagespeed";
-        rev = "v${psol.version}-stable";
-        sha256 = "0ry7vmkb2bx0sspl1kgjlrzzz6lbz07313ks2lr80rrdm2zb16wp";
+        # using unstable version to fix compilation against nginx 1.23.0
+        rev = "71e24c1c47113acb5924d8cb523d572b376e9dd0";
+        sha256 = "sha256-Fvshj+D/rDqsD0B6T6srYYvmJ9dpT3k8IMLyUfRl/TQ=";
       };
     in runCommand "ngx_pagespeed" {
       meta = {
