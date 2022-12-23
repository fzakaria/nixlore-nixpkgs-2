From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/nginx: don't fail config validation with dh params
Date: Fri, 23 Dec 2022 13:03:20 +0000
Message-ID: <207413.patch.826c415ec8b0@nixpkgs.nixlore.dev>
In-Reply-To: <207413@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413/commits/826c415ec8b001a01eda49786e139660ca77e107
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/nginx/default.nix  |  4 ++++
 nixos/tests/nginx.nix                               | 13 ++++++++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index f57b0e748c88..2da1ab3c00a6 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -401,6 +401,7 @@ let
     openssl req -new -key $out/server.key -out server.csr \
     -subj "/C=UK/ST=Warwickshire/L=Leamington/O=OrgName/OU=IT Department/CN=example.com"
     openssl x509 -req -days 1 -in server.csr -signkey $out/server.key -out $out/server.crt
+    openssl dhparam -out $out/dhparam.pem 1024
   '';
   fakednsConfig = builtins.toFile "fakednsConfig" ''
     [Settings]
@@ -429,8 +430,11 @@ let
     -e "s|ssl_certificate .*;|ssl_certificate ${snakeOilCert}/server.crt;|g" \
     -e "s|ssl_trusted_certificate .*;|ssl_trusted_certificate ${snakeOilCert}/server.crt;|g" \
     -e "s|ssl_certificate_key .*;|ssl_certificate_key ${snakeOilCert}/server.key;|g" \
+    -e "s|ssl_password_file .*;||g" \
+    -e "s|ssl_dhparam .*;|ssl_dhparam ${snakeOilCert}/dhparam.pem;|g" \
     > conf
 
+
     # nginx absolutely wants to resolve hostnames of upstream servers during parsing.
     # we run a fake dns server inside a network namespace to fake that.
     mkdir -p root/etc
diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index 2bba06080fdb..c01602754c2e 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -62,8 +62,19 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       # configuration validation must not fail when configuration references
       # unreachable hostnames, https://github.com/NixOS/nixpkgs/issues/207409
       specialisation.configValidationRegression.configuration = {
-        services.nginx.virtualHosts."1.my.test".locations."/".proxyPass = "http://some.other.domain";
+        services.nginx.virtualHosts."1.my.test" = {
+          addSSL = true;
+          sslTrustedCertificate = "/dev/nonexistent/ca";
+          sslCertificateKey = "/dev/nonexistent/key";
+          sslCertificate = "/dev/nonexistent/cert";
+          locations."/".proxyPass = "http://some.other.domain";
+        };
         services.nginx.upstreams."yay".servers."1.2.3.4:3000" = {};
+        services.nginx.sslDhparam = "/var/lib/dhparams/nginx.pem";
+        security.dhparams = {
+          stateful = true;
+          params = { nginx.bits = 2048; };
+        };
       };
 
       specialisation.reloadWithErrorsSystem.configuration = {
