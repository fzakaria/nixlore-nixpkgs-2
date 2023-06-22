From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: Add option to pre-compress assets
Date: Thu, 22 Jun 2023 12:52:18 +0000
Message-ID: <239198.patch.e96522be1cff@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198/commits/e96522be1cff7f1b9d349510b7d7d938b8358c04
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option which pre-compresses assets of the nextcloud webroot
at system build time using `compressDrvWeb`.

The nextcloud nginx config unconditionally activates gzip compression to
significantly reduce the transmission size of these assets. By
pre-compressing them, even better compression factors can be reached
while avoiding the constant on-the-fly compression of the same files.
The advantages are even bigger when using sendfile on either an
unencrypted HTTP connection or in combination with KTLS by avoiding a
copy into the userspace.
The trade-off is an increased storage size holding these pre-compressed
artifacts.
---
 nixos/modules/services/web-apps/nextcloud.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index f5ffd2c46a81..914c1f03f2e5 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -52,7 +52,7 @@ let
     };
   };
 
-  webroot =
+  packageWithApps =
     pkgs.runCommand "${overridePackage.name or "nextcloud"}-with-apps"
       {
         preferLocalBuild = true;
@@ -74,6 +74,9 @@ let
         )}
       '';
 
+  webroot =
+    if cfg.enableCompressedAssets then pkgs.compressDrvWeb packageWithApps { } else packageWithApps;
+
   inherit (cfg) datadir;
 
   phpPackage = cfg.phpPackage.buildEnv {
@@ -474,6 +477,12 @@ in
       example = "php82";
     };
 
+    enableCompressedAssets = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to provide gzip, brotli and zstd pre-compressed assets for lower CPU usage and less transfer size in production. This leads to longer build times and bigger derivation size.";
+    };
+
     finalPackage = lib.mkOption {
       type = lib.types.package;
       readOnly = true;
