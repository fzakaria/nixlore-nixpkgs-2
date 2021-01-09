From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nextcloud: add phpPackage option
Date: Sat, 09 Jan 2021 17:14:26 +0000
Message-ID: <108872.patch.e78f01ffd755@nixpkgs.nixlore.dev>
In-Reply-To: <108872@nixpkgs.nixlore.dev>
References: <108872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108872/commits/e78f01ffd7557e30ea1956839562f281cd92a19e
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index da019aa25079..6960f1ce8b8e 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -6,17 +6,10 @@ let
   cfg = config.services.nextcloud;
   fpm = config.services.phpfpm.pools.nextcloud;
 
-  phpPackage =
-    let
-      base = pkgs.php74;
-    in
-      base.buildEnv {
-        extensions = { enabled, all }: with all;
-          enabled ++ [
-            apcu redis memcached imagick
-          ];
-        extraConfig = phpOptionsStr;
-      };
+  phpPackage = cfg.phpPackage.buildEnv {
+    extensions = { enabled, all }: enabled ++ (with all; [ apcu redis memcached imagick ]);
+    extraConfig = phpOptionsStr;
+  };
 
   toKeyValue = generators.toKeyValue {
     mkKeyValue = generators.mkKeyValueDefault {} " = ";
@@ -116,6 +109,25 @@ in {
       '';
     };
 
+    phpPackage = mkOption {
+      type = types.package;
+      default = pkgs.php74;
+      defaultText = "pkgs.php74";
+      description = ''
+        The base PHP package to use for nextcloud.
+
+        <note><para>
+          Various modifications will automatically be applied to this package by the
+          Nextcloud module, such as setting <literal>upload_max_filesize</literal>,
+          including the <package>pkgs.php.extensions.imagick</package> extension,
+          etc...
+        </para></note>
+      '';
+      example = literalExample ''
+        pkgs.php74.withExtensions ({ enabled, all }: enabled ++ [ all.pdlib ])
+      '';
+    };
+
     phpOptions = mkOption {
       type = types.attrsOf types.str;
       default = {
