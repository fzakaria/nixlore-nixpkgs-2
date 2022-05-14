From: "Victor" <victor@xirion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hedgedoc: fix and add config options
Date: Sat, 14 May 2022 23:28:16 +0000
Message-ID: <173070.patch.916fa2c46bae@nixpkgs.nixlore.dev>
In-Reply-To: <173070@nixpkgs.nixlore.dev>
References: <173070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173070/commits/916fa2c46bae262f7258ad4a9c0f1c1eb6e5fe4b
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fixed minio endpoint config option name
* add requireFreeURLAuthentication config option
---
 nixos/modules/services/web-apps/hedgedoc.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index 6a46ffbd17d4..13893cbf005a 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -197,6 +197,13 @@ in
           Whether to allow note creation by accessing a nonexistent note URL.
         '';
       };
+      requireFreeURLAuthentication = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to require authentication for FreeURL mode style note creation.
+        '';
+      };
       defaultPermission = mkOption {
         type = types.enum [ "freely" "editable" "limited" "locked" "private" ];
         default = "editable";
@@ -431,7 +438,7 @@ in
                 Minio secret key.
               '';
             };
-            endpoint = mkOption {
+            endPoint = mkOption {
               type = types.str;
               description = ''
                 Minio endpoint.
