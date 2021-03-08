From: "Benjamin Koch" <bbbsnowball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nextcloud: Add test for services.nextcloud.disableImagemagick
Date: Mon, 08 Mar 2021 00:16:43 +0000
Message-ID: <115372.patch.d83a43a396c7@nixpkgs.nixlore.dev>
In-Reply-To: <115372@nixpkgs.nixlore.dev>
References: <115372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115372/commits/d83a43a396c7ec5ac2cd633262648306e25c6789
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/basic.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
index 0b8e1937128c..5d31165208cb 100644
--- a/nixos/tests/nextcloud/basic.nix
+++ b/nixos/tests/nextcloud/basic.nix
@@ -7,7 +7,7 @@ in {
     maintainers = [ globin eqyiel ];
   };
 
-  nodes = {
+  nodes = rec {
     # The only thing the client needs to do is download a file.
     client = { ... }: {
       services.davfs2.enable = true;
@@ -47,6 +47,11 @@ in {
 
       environment.systemPackages = [ cfg.services.nextcloud.occ ];
     };
+
+    nextcloudWithoutMagick = args@{ config, pkgs, lib, ... }:
+      lib.mkMerge
+      [ (nextcloud args)
+        { services.nextcloud.disableImagemagick = true; } ];
   };
 
   testScript = let
@@ -69,7 +74,8 @@ in {
       diff <(echo 'hi') <(${pkgs.rclone}/bin/rclone cat nextcloud:test-shared-file)
     '';
   in ''
-    start_all()
+    nextcloud.start()
+    client.start()
     nextcloud.wait_for_unit("multi-user.target")
     # This is just to ensure the nextcloud-occ program is working
     nextcloud.succeed("nextcloud-occ status")
@@ -82,5 +88,13 @@ in {
         "${withRcloneEnv} ${diffSharedFile}"
     )
     assert "hi" in client.succeed("cat /mnt/dav/test-shared-file")
+
+    #client.succeed("nix path-info -r " + nextcloud.script + " | grep imagick")
+    #client.fail("nix path-info -r " + nextcloudWithoutMagick.script + " | grep imagick")
+    assert os.system("nix path-info -r " + nextcloud.script + " | grep imagick") == 0
+    assert (
+        os.system("nix path-info -r " + nextcloudWithoutMagick.script + " | grep imagick")
+        != 0
+    )
   '';
 })
