From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/nginx: slightly smarter regex for config validation
Date: Fri, 23 Dec 2022 13:03:15 +0000
Message-ID: <207413.patch.db13557ed100@nixpkgs.nixlore.dev>
In-Reply-To: <207413@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413/commits/db13557ed100d63c3e02e25515779fb0de3e0a3a
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 2da1ab3c00a6..306ec43f8b07 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -427,11 +427,11 @@ let
   validatedConfigFile = pkgs.runCommand "validated-nginx.conf" { nativeBuildInputs = [ cfg.package pkgs.bubblewrap pkgs.fakedns pkgs.getent ]; } ''
     # nginx absolutely wants to read the certificates even when told to only validate config, so let's provide fake certs
     sed ${configFile} \
-    -e "s|ssl_certificate .*;|ssl_certificate ${snakeOilCert}/server.crt;|g" \
-    -e "s|ssl_trusted_certificate .*;|ssl_trusted_certificate ${snakeOilCert}/server.crt;|g" \
-    -e "s|ssl_certificate_key .*;|ssl_certificate_key ${snakeOilCert}/server.key;|g" \
-    -e "s|ssl_password_file .*;||g" \
-    -e "s|ssl_dhparam .*;|ssl_dhparam ${snakeOilCert}/dhparam.pem;|g" \
+    -e "s|ssl_certificate [^;]*;|ssl_certificate ${snakeOilCert}/server.crt;|g" \
+    -e "s|ssl_trusted_certificate [^;]*;|ssl_trusted_certificate ${snakeOilCert}/server.crt;|g" \
+    -e "s|ssl_certificate_key [^;]*;|ssl_certificate_key ${snakeOilCert}/server.key;|g" \
+    -e "s|ssl_password_file [^;]*;||g" \
+    -e "s|ssl_dhparam [^;]*;|ssl_dhparam ${snakeOilCert}/dhparam.pem;|g" \
     > conf
 
 
