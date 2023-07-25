From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nextcloud: Move options into now freeForm settings
Date: Tue, 25 Jul 2023 09:31:58 +0000
Message-ID: <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
In-Reply-To: <245352@nixpkgs.nixlore.dev>
References: <245352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245352/commits/d4c1fd9c8fa562696eef34bb230c6de4d43b8034
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  14 +
 nixos/modules/services/web-apps/nextcloud.nix | 252 +++++++++---------
 2 files changed, 146 insertions(+), 120 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index f9cc4337af7e..51047f3b91a1 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -276,6 +276,20 @@
   to review the new defaults and description of
   [](#opt-services.nextcloud.poolSettings).
 
+- Nextcloud's object store configuration is now done inside the free form settings type. All configuration options of the namespace `config.objectstore.s3` need to be moved to the [](#opt-services.nextcloud.settings.objectstore.arguments) option.
+  Note that two option names should be renamed: useSsl -> use_ssl and usePathStyle -> use_path_style.
+  Further instead of using secretFile and sseCKeyFile inside the objectstore scope, put both secrets
+  into the JSON-file specified in the secretFile options. This file should contain both secrets in this format:
+  {
+    "objectstore": {
+      "arguments": {
+        "secret": "mysecret123",
+        "sse_c_key": "mysecret123"
+      }
+    }
+  }
+  Additionally set settings.objectstore.class = "\\OC\\Files\\ObjectStore\\S3" in S3 should be used.
+
 - The `services.locate` module does no longer support findutil's `locate` due to its inferior performance compared to `mlocate` and `plocate`. The new default is `plocate`.
   As the `service.locate.localuser` option only applied when using findutil's `locate`, it has also been removed.
 
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index de6ebeaf5170..51d616affa38 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -154,24 +154,7 @@ let
 
   overrideConfig = let
     c = cfg.config;
-    requiresReadSecretFunction = c.dbpassFile != null || c.objectstore.s3.enable;
-    objectstoreConfig = let s3 = c.objectstore.s3; in optionalString s3.enable ''
-      'objectstore' => [
-        'class' => '\\OC\\Files\\ObjectStore\\S3',
-        'arguments' => [
-          'bucket' => '${s3.bucket}',
-          'autocreate' => ${boolToString s3.autocreate},
-          'key' => '${s3.key}',
-          'secret' => nix_read_secret('s3_secret'),
-          ${optionalString (s3.hostname != null) "'hostname' => '${s3.hostname}',"}
-          ${optionalString (s3.port != null) "'port' => ${toString s3.port},"}
-          'use_ssl' => ${boolToString s3.useSsl},
-          ${optionalString (s3.region != null) "'region' => '${s3.region}',"}
-          'use_path_style' => ${boolToString s3.usePathStyle},
-          ${optionalString (s3.sseCKeyFile != null) "'sse_c_key' => nix_read_secret('s3_sse_c_key'),"}
-        ],
-      ]
-    '';
+    requiresReadSecretFunction = c.dbpassFile != null;
     showAppStoreSetting = cfg.appstoreEnable != null || cfg.extraApps != {};
     renderedAppStoreSetting =
       let
@@ -230,7 +213,6 @@ let
       ${optionalString (c.dbtableprefix != null) "'dbtableprefix' => '${toString c.dbtableprefix}',"}
       ${optionalString (c.dbpassFile != null) "'dbpassword' => nix_read_secret('dbpass'),"}
       'dbtype' => '${c.dbtype}',
-      ${objectstoreConfig}
     ];
 
     $CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
@@ -275,6 +257,53 @@ in {
     (mkRenamedOptionModule
       [ "services" "nextcloud" "config" "trustedProxies" ] [ "services" "nextcloud" "settings" "trusted_proxies" ])
     (mkRenamedOptionModule ["services" "nextcloud" "extraOptions" ] [ "services" "nextcloud" "settings" ])
+
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" "bucket" ] [ "services" "nextcloud" "settings" "objectstore" "arguments" ])
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" "autocreate" ] [ "services" "nextcloud" "settings" "objectstore" "autocreate" ])
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" "key" ] [ "services" "nextcloud" "settings" "objectstore" "key" ])
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" "hostname" ] [ "services" "nextcloud" "settings" "objectstore" "hostname" ])
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" "port" ] [ "services" "nextcloud" "settings" "objectstore" "port" ])
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" "useSsl" ] [ "services" "nextcloud" "settings" "objectstore" "use_ssl" ])
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" "region" ] [ "services" "nextcloud" "settings" "objectstore" "region" ])
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" "usePathStyle" ] [ "services" "nextcloud" "settings" "objectstore" "use_path_style" ])
+    (mkRenamedOptionModule ["services" "nextcloud" "config" "objectstore" ] [ "services" "nextcloud" "settings" "objectstore" ])
+    (mkRemovedOptionModule [ "services" "nextcloud" "config" "objectstore" "enable" ] ''
+      Please move all configuration options from config.objectstore into settings.objectstore.arguments.
+      Note that two option names should be renamed: useSsl -> use_ssl and usePathStyle -> use_path_style.
+      Further instead of using secretFile and sseCKeyFile inside the objectstore scope, put both secrets
+      into the file specified in secretFile. This JSON-file should contain both secrets in this format:
+      {
+        "objectstore": {
+          "arguments": {
+            "secret": "mysecret123",
+            "sse_c_key": "mysecret123"
+          }
+        }
+      }
+      Additionally set settings.objectstore.class = "\\OC\\Files\\ObjectStore\\S3" in S3 should be used.
+    '')
+    (mkRemovedOptionModule [ "services" "nextcloud" "config" "objectstore" "secretFile" ] ''
+      Specify this objectstore secret using the secretFile option. Inside this JSON-file the secret is set
+      in this format:
+      {
+        "objectstore": {
+          "arguments": {
+            "secret": "mysecret123"
+          }
+        }
+      }
+    '')
+    (mkRemovedOptionModule [ "services" "nextcloud" "config" "objectstore" "sseCKeyFile" ] ''
+      Specify this objectstore secret using the secretFile option. Inside this JSON-file the secret is set
+      in this format:
+      {
+        "objectstore": {
+          "arguments": {
+            "sse_c_key": "mysecret123"
+          }
+        }
+      }
+    '')
   ];
 
   options.services.nextcloud = {
@@ -541,107 +570,6 @@ in {
           set only in the initial setup of Nextcloud by the systemd service `nextcloud-setup.service`.
         '';
       };
-      objectstore = {
-        s3 = {
-          enable = mkEnableOption ''
-            S3 object storage as primary storage.
-
-            This mounts a bucket on an Amazon S3 object storage or compatible
-            implementation into the virtual filesystem.
-
-            Further details about this feature can be found in the
-            [upstream documentation](https://docs.nextcloud.com/server/22/admin_manual/configuration_files/primary_storage.html)
-          '';
-          bucket = mkOption {
-            type = types.str;
-            example = "nextcloud";
-            description = ''
-              The name of the S3 bucket.
-            '';
-          };
-          autocreate = mkOption {
-            type = types.bool;
-            description = ''
-              Create the objectstore if it does not exist.
-            '';
-          };
-          key = mkOption {
-            type = types.str;
-            example = "EJ39ITYZEUH5BGWDRUFY";
-            description = ''
-              The access key for the S3 bucket.
-            '';
-          };
-          secretFile = mkOption {
-            type = types.str;
-            example = "/var/nextcloud-objectstore-s3-secret";
-            description = ''
-              The full path to a file that contains the access secret.
-            '';
-          };
-          hostname = mkOption {
-            type = types.nullOr types.str;
-            default = null;
-            example = "example.com";
-            description = ''
-              Required for some non-Amazon implementations.
-            '';
-          };
-          port = mkOption {
-            type = types.nullOr types.port;
-            default = null;
-            description = ''
-              Required for some non-Amazon implementations.
-            '';
-          };
-          useSsl = mkOption {
-            type = types.bool;
-            default = true;
-            description = ''
-              Use SSL for objectstore access.
-            '';
-          };
-          region = mkOption {
-            type = types.nullOr types.str;
-            default = null;
-            example = "REGION";
-            description = ''
-              Required for some non-Amazon implementations.
-            '';
-          };
-          usePathStyle = mkOption {
-            type = types.bool;
-            default = false;
-            description = ''
-              Required for some non-Amazon S3 implementations.
-
-              Ordinarily, requests will be made with
-              `http://bucket.hostname.domain/`, but with path style
-              enabled requests are made with
-              `http://hostname.domain/bucket` instead.
-            '';
-          };
-          sseCKeyFile = mkOption {
-            type = types.nullOr types.path;
-            default = null;
-            example = "/var/nextcloud-objectstore-s3-sse-c-key";
-            description = ''
-              If provided this is the full path to a file that contains the key
-              to enable [server-side encryption with customer-provided keys][1]
-              (SSE-C).
-
-              The file must contain a random 32-byte key encoded as a base64
-              string, e.g. generated with the command
-
-              ```
-              openssl rand 32 | base64
-              ```
-
-              [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/ServerSideEncryptionCustomerKeys.html
-            '';
-          };
-        };
-      };
     };
 
     enableImagemagick = mkEnableOption ''
@@ -820,6 +748,79 @@ in {
               Only has an effect in Nextcloud 23 and later.
             '';
           };
+          objectstore = {
+            class = mkOption {
+              type = types.str;
+              example = "\\OC\\Files\\ObjectStore\\S3";
+              description = ''
+                The object store class to be used.
+              '';
+            };
+            arguments = {
+              bucket = mkOption {
+                type = types.str;
+                example = "nextcloud";
+                description = ''
+                  The name of the S3 bucket.
+                '';
+              };
+              autocreate = mkOption {
+                type = types.bool;
+                description = ''
+                  Create the objectstore if it does not exist.
+                '';
+              };
+              key = mkOption {
+                type = types.str;
+                example = "EJ39ITYZEUH5BGWDRUFY";
+                description = ''
+                  The access key for the S3 bucket.
+                '';
+              };
+              hostname = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "example.com";
+                description = ''
+                  Required for some non-Amazon implementations.
+                '';
+              };
+              port = mkOption {
+                type = types.nullOr types.port;
+                default = null;
+                description = ''
+                  Required for some non-Amazon implementations.
+                '';
+              };
+              use_ssl = mkOption {
+                type = types.bool;
+                default = true;
+                description = ''
+                  Use SSL for objectstore access.
+                '';
+              };
+              region = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "REGION";
+                description = ''
+                  Required for some non-Amazon implementations.
+                '';
+              };
+              use_path_style = mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                  Required for some non-Amazon S3 implementations.
+
+                  Ordinarily, requests will be made with
+                  `http://bucket.hostname.domain/`, but with path style
+                  enabled requests are made with
+                  `http://hostname.domain/bucket` instead.
+                '';
+              };
+            };
+          };
         };
       };
       default = {};
@@ -915,6 +916,17 @@ in {
         ++ (optional (versionOlder cfg.package.version "31") (upgradeWarning 30 "25.05"))
         ;
 
+      assertions = [
+        {
+          assertion = builtins.hasAttr "objectstore.arguments.secret" cfg.settings != true;
+          message = ''It's discouraged to specify the objectstore secret inside the settings option. The secret will be copied into the Nix store and world-readable. Please use secretFile option to specify the objectstore secret.'';
+        }
+        {
+          assertion = builtins.hasAttr "objectstore.arguments.sse_c_key" cfg.settings != true;
+          message = ''It's discouraged to specify the objectstore sse_c_key inside the settings option. The secret will be copied into the Nix store and world-readable. Please use secretFile option to specify the objectstore sse_c_key.'';
+        }
+      ];
+
       services.nextcloud.package = with pkgs;
         mkDefault (
           if pkgs ? nextcloud
