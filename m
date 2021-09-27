From: "mitchmindtree" <mail@mitchellnordine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/nextcloud: Make `objectstore.s3.useSsl` explicitly true by default
Date: Mon, 27 Sep 2021 07:23:21 +0000
Message-ID: <139604.patch.fbffaddefe1d@nixpkgs.nixlore.dev>
In-Reply-To: <139604@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604/commits/fbffaddefe1db5b7ba0a86b302902311d8c06411
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to match the nextcloud default behaviour observed here:

https://github.com/nextcloud/server/blob/e2116e2fb226890341c548e3f7d79c0ac63c1b06/lib/private/Files/ObjectStore/S3ConnectionTrait.php#L83
---
 nixos/modules/services/web-apps/nextcloud.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index f2b50ec43a4c..7794cf4518f1 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -368,8 +368,8 @@ in {
             '';
           };
           useSsl = mkOption {
-            type = types.nullOr types.bool;
-            default = null;
+            type = types.bool;
+            default = true;
             description = ''
               Use SSL for objectstore access.
             '';
@@ -573,7 +573,7 @@ in {
               'secret' => nix_read_secret('${s3.secretFile}'),
               ${optionalString (s3.hostname != null) "'hostname' => '${s3.hostname}',"}
               ${optionalString (s3.port != null) "'port' => ${toString s3.port},"}
-              ${optionalString (s3.useSsl != null) "'use_ssl' => ${boolToString s3.useSsl},"}
+              'use_ssl' => ${boolToString s3.useSsl},
               ${optionalString (s3.region != null) "'region' => '${s3.region}',"}
               'use_path_style' => ${boolToString s3.usePathStyle},
             ],
