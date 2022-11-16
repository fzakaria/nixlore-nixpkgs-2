From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] nixos/peertube: add quic header to nginx configuration
Date: Wed, 16 Nov 2022 08:05:24 +0000
Message-ID: <201463.patch.7ca65b2f5be6@nixpkgs.nixlore.dev>
In-Reply-To: <201463@nixpkgs.nixlore.dev>
References: <201463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201463/commits/7ca65b2f5be692268be28bfcf2bb9e814ff9085f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 3f3864b688e6..4e303c2e0370 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -69,6 +69,8 @@ let
 
   nginxCommonHeaders = lib.optionalString cfg.enableWebHttps ''
     add_header Strict-Transport-Security      'max-age=63072000; includeSubDomains';
+  '' + lib.optionalString config.services.nginx.virtualHosts.${cfg.localDomain}.http3 ''
+    add_header Alt-Svc                        'h3=":443"; ma=86400';
   '' + ''
     add_header Access-Control-Allow-Origin    '*';
     add_header Access-Control-Allow-Methods   'GET, OPTIONS';
@@ -491,6 +493,8 @@ in {
             add_header X-File-Maximum-Size              8G always;
           '' + lib.optionalString cfg.enableWebHttps ''
             add_header Strict-Transport-Security        'max-age=63072000; includeSubDomains';
+          '' + lib.optionalString config.services.nginx.virtualHosts.${cfg.localDomain}.http3 ''
+            add_header Alt-Svc                          'h3=":443"; ma=86400';
           '';
         };
 
@@ -503,6 +507,8 @@ in {
             add_header X-File-Maximum-Size              4M always;
           '' + lib.optionalString cfg.enableWebHttps ''
             add_header Strict-Transport-Security        'max-age=63072000; includeSubDomains';
+          '' + lib.optionalString config.services.nginx.virtualHosts.${cfg.localDomain}.http3 ''
+            add_header Alt-Svc                          'h3=":443"; ma=86400';
           '';
         };
 
@@ -568,6 +574,8 @@ in {
             add_header Cache-Control                    'public, max-age=604800, immutable';
           '' + lib.optionalString cfg.enableWebHttps ''
             add_header Strict-Transport-Security        'max-age=63072000; includeSubDomains';
+          '' + lib.optionalString config.services.nginx.virtualHosts.${cfg.localDomain}.http3 ''
+            add_header Alt-Svc                          'h3=":443"; ma=86400';
           '';
         };
 
