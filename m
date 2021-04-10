From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Sat, 10 Apr 2021 14:02:53 +0000
Message-ID: <119039.patch.e7784faee793@nixpkgs.nixlore.dev>
In-Reply-To: <119039@nixpkgs.nixlore.dev>
References: <119039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119039/commits/e7784faee79312e5c5fd352eb3feeb67fadaf6ae
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix       | 14 +++++++++-----
 .../services/web-servers/nginx/vhost-options.nix | 16 ++++++++++++----
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 52fcce6d17b4..c934d96d2c8a 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -289,11 +289,15 @@ let
             return 301 http${optionalString hasSSL "s"}://${vhost.globalRedirect}$request_uri;
           ''}
           ${optionalString hasSSL ''
-            ssl_certificate ${vhost.sslCertificate};
-            ssl_certificate_key ${vhost.sslCertificateKey};
-          ''}
-          ${optionalString (hasSSL && vhost.sslTrustedCertificate != null) ''
-            ssl_trusted_certificate ${vhost.sslTrustedCertificate};
+            ${optionalString (vhost.sslCertificate != null) ''
+              ssl_certificate ${vhost.sslCertificate};
+            ''}
+            ${optionalString (vhost.sslCertificateKey != null) ''
+              ssl_certificate_key ${vhost.sslCertificateKey};
+            ''}
+            ${optionalString (vhost.sslTrustedCertificate != null) ''
+              ssl_trusted_certificate ${vhost.sslTrustedCertificate};
+            ''}
           ''}
 
           ${mkBasicAuth vhostName vhost}
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index cf211ea9a71b..72010856916f 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -119,15 +119,23 @@ with lib;
     };
 
     sslCertificate = mkOption {
-      type = types.path;
+      type = types.nullOr types.path;
+      default = null;
       example = "/var/host.cert";
-      description = "Path to server SSL certificate.";
+      description = ''
+        Path to server SSL certificate. Can be left unset, for example if
+        <literal>ssl_reject_handshake</literal> is used.
+      '';
     };
 
     sslCertificateKey = mkOption {
-      type = types.path;
+      type = types.nullOr types.path;
+      default = null;
       example = "/var/host.key";
-      description = "Path to server SSL certificate key.";
+      description = ''
+        Path to server SSL certificate key. Can be left unset, for example if
+        <literal>ssl_reject_handshake</literal> is used.
+      '';
     };
 
     sslTrustedCertificate = mkOption {
