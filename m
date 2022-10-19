From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Wed, 19 Oct 2022 04:32:18 +0000
Message-ID: <196696.patch.b6d11ef2c6f4@nixpkgs.nixlore.dev>
In-Reply-To: <196696@nixpkgs.nixlore.dev>
References: <196696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196696/commits/b6d11ef2c6f46ce706f04a4b3a15f80e4eb37ca4
X-GitHub-Login: rvem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/40932
---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index ccf8804943ac..28b288245b24 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -162,13 +162,15 @@ with lib;
     };
 
     sslCertificate = mkOption {
-      type = types.path;
+      type = types.nullOr types.path;
+      default = null;
       example = "/var/host.cert";
       description = lib.mdDoc "Path to server SSL certificate.";
     };
 
     sslCertificateKey = mkOption {
-      type = types.path;
+      type = types.nullOr types.path;
+      default = null;
       example = "/var/host.key";
       description = lib.mdDoc "Path to server SSL certificate key.";
     };
