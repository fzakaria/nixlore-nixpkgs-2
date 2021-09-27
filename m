From: "mitchmindtree" <mail@mitchellnordine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/nextcloud: Simplify `objectstore.s3` options, remove submodule
Date: Mon, 27 Sep 2021 07:23:20 +0000
Message-ID: <139604.patch.b23d6a4113bb@nixpkgs.nixlore.dev>
In-Reply-To: <139604@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604/commits/b23d6a4113bb087357d66e5073c1ee6883eb1744
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the submodule in favour of using an attrset.

Also:

- Makes better use of nix's laziness in config expansion.
- Makes use of `boolToString` where applicable.
---
 nixos/modules/services/web-apps/nextcloud.nix | 82 ++++++-------------
 1 file changed, 24 insertions(+), 58 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index e07c57b47bf4..f2b50ec43a4c 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -313,8 +313,17 @@ in {
         '';
       };
 
-      objectstore = let
-        s3Arguments = {
+      objectstore = {
+        s3 = {
+          enable = mkEnableOption ''
+            S3 object storage as primary storage.
+
+            This mounts a bucket on an Amazon S3 object storage or compatible
+            implementation into the virtual filesystem.
+
+            See nextcloud's documentation on "Object Storage as Primary
+            Storage" for more details.
+          '';
           bucket = mkOption {
             type = types.str;
             example = "nextcloud";
@@ -386,38 +395,6 @@ in {
             '';
           };
         };
-      in mkOption {
-        type = types.nullOr (types.submodule {
-          options = {
-            s3 = mkOption {
-              type = types.submodule {
-                options = {
-                  enable = mkEnableOption "S3 object storage as primary storage.";
-                  arguments = mkOption {
-                    type = types.submodule {
-                      options = s3Arguments;
-                    };
-                    description = ''
-                      Configuration arguments for the object storage.
-                    '';
-                  };
-                };
-              };
-              description = ''
-                Mounts a bucket on an Amazon S3 object storage or compatible
-                implementation into the virtual filesystem.
-              '';
-            };
-          };
-        });
-        default = null;
-        description = ''
-          Options for configuring object storage as nextcloud's primary storage.
-
-          See nextcloud's documentation on "Object Storage as Primary Storage"
-          for details on how to select the right class and argument set for
-          your needs.
-        '';
       };
     };
 
@@ -497,10 +474,6 @@ in {
         { assertion = versionOlder cfg.package.version "21" -> cfg.config.defaultPhoneRegion == null;
           message = "The `defaultPhoneRegion'-setting is only supported for Nextcloud >=21!";
         }
-        { assertion = acfg.objectstore == null
-            || (lists.count (v: v.enable) (attrsets.attrValues acfg.objectstore)) == 1;
-          message = "If using objectstore class as primary storage exactly one class can be enabled.";
-        }
       ];
 
       warnings = let
@@ -590,29 +563,22 @@ in {
         nextcloud-setup = let
           c = cfg.config;
           writePhpArrary = a: "[${concatMapStringsSep "," (val: ''"${toString val}"'') a}]";
-          requiresReadSecretFunction = c.dbpassFile != null
-            || (c.objectstore != null && c.objectstore.s3.enable);
-          objectstoreConfig = let
-            class = if c.objectstore.s3.enable then "S3" else "";
-            args = if c.objectstore.s3.enable then c.objectstore.s3.arguments else {};
-            classLine = '''class' => '\\OC\\Files\\ObjectStore\\${class}','';
-            argumentLines = optionalString c.objectstore.s3.enable ''
-              'bucket' => '${args.bucket}',
-              'autocreate' => ${toString args.autocreate},
-              'key' => '${args.key}',
-              'secret' => nix_read_secret('${args.secretFile}'),
-              ${optionalString (args.hostname != null) "'hostname' => '${args.hostname}',"}
-              ${optionalString (args.port != null) "'port' => ${toString args.port},"}
-              ${optionalString (args.useSsl != null) "'use_ssl' => ${if args.useSsl then "true" else "false"},"}
-              ${optionalString (args.region != null) "'region' => '${args.region}',"}
-              'use_path_style' => ${if args.usePathStyle then "true" else "false"},
-            '';
-          in optionalString (c.objectstore != null) '''objectstore' => [
-            ${classLine}
+          requiresReadSecretFunction = c.dbpassFile != null || c.objectstore.s3.enable;
+          objectstoreConfig = let s3 = c.objectstore.s3; in optionalString s3.enable '''objectstore' => [
+            'class' => '\\OC\\Files\\ObjectStore\\S3',
             'arguments' => [
-              ${argumentLines}
+              'bucket' => '${s3.bucket}',
+              'autocreate' => ${boolToString s3.autocreate},
+              'key' => '${s3.key}',
+              'secret' => nix_read_secret('${s3.secretFile}'),
+              ${optionalString (s3.hostname != null) "'hostname' => '${s3.hostname}',"}
+              ${optionalString (s3.port != null) "'port' => ${toString s3.port},"}
+              ${optionalString (s3.useSsl != null) "'use_ssl' => ${boolToString s3.useSsl},"}
+              ${optionalString (s3.region != null) "'region' => '${s3.region}',"}
+              'use_path_style' => ${boolToString s3.usePathStyle},
             ],
           ]'';
+
           overrideConfig = pkgs.writeText "nextcloud-config.php" ''
             <?php
             ${optionalString requiresReadSecretFunction ''
