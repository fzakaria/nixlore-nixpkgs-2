From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add option to define mime types file
Date: Mon, 02 Jan 2023 17:47:57 +0000
Message-ID: <208785.patch.6cff1ef37235@nixpkgs.nixlore.dev>
In-Reply-To: <208785@nixpkgs.nixlore.dev>
References: <208785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208785/commits/6cff1ef372359c417307716b809375346bba2712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 95e600ea79a5..86299c8bf4b3 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -115,7 +115,7 @@ let
       # The mime type definitions included with nginx are very incomplete, so
       # we use a list of mime types from the mailcap package, which is also
       # used by most other Linux distributions by default.
-      include ${pkgs.mailcap}/etc/nginx/mime.types;
+      include ${cfg.mimeTypesFile};
       # When recommendedOptimisation is disabled nginx fails to start because the mailmap mime.types database
       # contains 1026 enries and the default is only 1024. Setting to a higher number to remove the need to
       # overwrite it because nginx does not allow duplicated settings.
@@ -580,6 +580,15 @@ in
         '';
       };
 
+      mimeTypesFile = mkOption {
+        default = "${pkgs.mailcap}/etc/nginx/mime.types";
+        defaultText = literalExpression "$''{pkgs.mailcap}/etc/nginx/mime.types";
+        type = types.path;
+        description = lib.mdDoc ''
+          Path to the mime.types file used by nginx.
+        '';
+      };
+
       validateConfig = mkOption {
         # FIXME: re-enable if we can make of the configurations work.
         #default = pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform;
