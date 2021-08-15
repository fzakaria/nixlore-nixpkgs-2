From: "Massimo Zaniboni" <mzan@dokmelody.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] docs: Improved the Nginx reverse proxy settings of Pleroma service
Date: Sun, 15 Aug 2021 17:35:53 +0000
Message-ID: <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
In-Reply-To: <134257@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257/commits/fc26a8135e71340fddaa8744f6fa1678c59357cd
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pleroma.xml | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
index 14cbf7ac91b4..ad0a481af28b 100644
--- a/nixos/modules/services/networking/pleroma.xml
+++ b/nixos/modules/services/networking/pleroma.xml
@@ -136,18 +136,27 @@ services.nginx = {
   enable = true;
   addSSL = true;
 
+  recommendedTlsSettings = true;
+  recommendedOptimisation = true;
+  recommendedGzipSettings = true;
+
   recommendedProxySettings = false;
-  # NOTE: if enabled, the Proxy optimizations will override the Pleroma
+  # NOTE: if enabled, the NixOS proxy optimizations will override the Pleroma
   # specific settings, and they will enter in conflict.
 
   virtualHosts = {
     "pleroma.example.net" = {
+      http2 = true;
       enableACME = true;
       forceSSL = true;
 
       locations."/" = {
         proxyPass = "http://127.0.0.1:4000";
+
         extraConfig = ''
+          etag on;
+          gzip on;
+
           add_header 'Access-Control-Allow-Origin' '*' always;
           add_header 'Access-Control-Allow-Methods' 'POST, PUT, DELETE, GET, PATCH, OPTIONS' always;
           add_header 'Access-Control-Allow-Headers' 'Authorization, Content-Type, Idempotency-Key' always;
@@ -165,7 +174,9 @@ services.nginx = {
           proxy_set_header Upgrade $http_upgrade;
           proxy_set_header Connection "upgrade";
           proxy_set_header Host $host;
+
           client_max_body_size 16m;
+          # NOTE: increase if users need to upload very big files
         '';
       };
     };
