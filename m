From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/nextcloud: Use settings option in objectstore test
Date: Tue, 25 Jul 2023 09:31:57 +0000
Message-ID: <245352.patch.3f3462ff2051@nixpkgs.nixlore.dev>
In-Reply-To: <245352@nixpkgs.nixlore.dev>
References: <245352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245352/commits/3f3462ff20511b5cc0287fdaead3bdb561c1c0b0
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/with-objectstore.nix | 39 ++++++++++++++++------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
index 5a2a4a6fd0f1..3d7f684cfe3a 100644
--- a/nixos/tests/nextcloud/with-objectstore.nix
+++ b/nixos/tests/nextcloud/with-objectstore.nix
@@ -38,17 +38,21 @@ runTest (
 
           services.nextcloud.config.dbtype = "sqlite";
 
-          services.nextcloud.config.objectstore.s3 = {
-            enable = true;
-            bucket = "nextcloud";
-            autocreate = true;
-            key = accessKey;
-            secretFile = "${pkgs.writeText "secretKey" secretKey}";
-            hostname = "nextcloud";
-            useSsl = false;
-            port = 9000;
-            usePathStyle = true;
-            region = "us-east-1";
+          services.nextcloud = {
+            settings.objectstore = {
+              class = "\\OC\\Files\\ObjectStore\\S3";
+              arguments = {
+                bucket = "nextcloud";
+                autocreate = true;
+                key = accessKey;
+                hostname = "nextcloud";
+                use_ssl = false;
+                port = 9000;
+                use_path_style = true;
+                region = "us-east-1";
+              };
+            };
+            secretFile = "/etc/nextcloud-secrets.json";
           };
 
           services.minio = {
@@ -57,6 +61,19 @@ runTest (
             consoleAddress = "0.0.0.0:9001";
             inherit rootCredentialsFile;
           };
+
+          # This file is meant to contain secret options which should
+          # not go into the nix store. Here it is just used to set the
+          # objectstore secret.
+          environment.etc."nextcloud-secrets.json".text = ''
+            {
+              "objectstore": {
+                "arguments": {
+                  "secret": "${secretKey}"
+                }
+              }
+            }
+          '';
         };
     };
 
