From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add commonServerConfig option
Date: Wed, 28 Jun 2023 22:41:56 +0000
Message-ID: <240429.patch.000007c122b8@nixpkgs.nixlore.dev>
In-Reply-To: <240429@nixpkgs.nixlore.dev>
References: <240429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240429/commits/000007c122b85672b78037272c41adbbe693a1a4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e87159ba99c7..4c9156a37c22 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -400,6 +400,7 @@ let
             http3_hq ${if vhost.http3_hq then "on" else "off"};
           ''}
           ${acmeLocation}
+          ${cfg.commonServerConfig}
           ${optionalString (vhost.root != null) "root ${vhost.root};"}
           ${optionalString (vhost.globalRedirect != null) ''
             location / {
@@ -737,6 +738,15 @@ in
         '';
       };
 
+      commonServerConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = lib.mdDoc ''
+          Use this setting to add a common configuration snippet to every server block
+          defined in nix options.
+        '';
+      };
+
       httpConfig = mkOption {
         type = types.lines;
         default = "";
