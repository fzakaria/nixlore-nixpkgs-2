From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/nextcloud: minor fixups
Date: Tue, 21 Mar 2023 15:51:39 +0000
Message-ID: <222372.patch.cbc539c19fb9@nixpkgs.nixlore.dev>
In-Reply-To: <222372@nixpkgs.nixlore.dev>
References: <222372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222372/commits/cbc539c19fb9f95bb513eb724757bded539a8ae9
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Apply review comments.
* Default to PHP 8.2 for v26.
---
 nixos/modules/services/web-apps/nextcloud.nix | 6 +++---
 nixos/tests/nextcloud/openssl-sse.nix         | 1 -
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index f42375c3d50d..438b3baf314d 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -204,7 +204,7 @@ in {
     package = mkOption {
       type = types.package;
       description = lib.mdDoc "Which package to use for the Nextcloud instance.";
-      relatedPackages = [ "nextcloud24" "nextcloud25" ];
+      relatedPackages = [ "nextcloud24" "nextcloud25" "nextcloud26" ];
     };
     phpPackage = mkOption {
       type = types.package;
@@ -728,8 +728,8 @@ in {
         );
 
       services.nextcloud.phpPackage =
-        if versionOlder cfg.package.version "24" then pkgs.php80
-        else pkgs.php81;
+        if versionOlder cfg.package.version "26" then pkgs.php81
+        else pkgs.php82;
     }
 
     { assertions = [
diff --git a/nixos/tests/nextcloud/openssl-sse.nix b/nixos/tests/nextcloud/openssl-sse.nix
index cf7187323ab5..871947e1d2b2 100644
--- a/nixos/tests/nextcloud/openssl-sse.nix
+++ b/nixos/tests/nextcloud/openssl-sse.nix
@@ -80,7 +80,6 @@ in {
         nextcloudwithopenssl1.succeed("grep bye /var/lib/nextcloud/data/root/files/test-shared-file2")
         nextcloudwithopenssl1.succeed("${withRcloneEnv3} ${pkgs.rclone}/bin/rclone cat nextcloud:test-shared-file2 | grep bye")
 
-
     with subtest("Switch back to OpenSSL 1.1 and ensure that encrypted files are readable again"):
         nextcloudwithopenssl1.succeed("${openssl1-node}/bin/switch-to-configuration test")
         nextcloudwithopenssl1.wait_for_open_port(80)
