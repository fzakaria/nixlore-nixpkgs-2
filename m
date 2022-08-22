From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/ec2: pass -F backing image format as it is now necessary
Date: Mon, 22 Aug 2022 11:43:31 +0000
Message-ID: <187855.patch.c6ee6e2b0c25@nixpkgs.nixlore.dev>
In-Reply-To: <187855@nixpkgs.nixlore.dev>
References: <187855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187855/commits/c6ee6e2b0c25ff753cec19618ae2d2eb88a2ba7e
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/common/ec2.nix      |  5 ++++-
 nixos/tests/ec2.nix             |  5 ++++-
 nixos/tests/image-contents.nix  | 27 ++++++++++++++++-----------
 nixos/tests/openstack-image.nix | 31 +++++++++++++++++--------------
 4 files changed, 41 insertions(+), 27 deletions(-)

diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
index 64b0a91ac1f7..c08218b63efe 100644
--- a/nixos/tests/common/ec2.nix
+++ b/nixos/tests/common/ec2.nix
@@ -3,6 +3,7 @@
 with pkgs.lib;
 
 {
+  # image must be an attrset of the form: { path, format }
   makeEc2Test = { name, image, userData, script, hostname ? "ec2-instance", sshPublicKey ? null, meta ? {} }:
     let
       metaData = pkgs.stdenv.mkDerivation {
@@ -37,7 +38,9 @@ with pkgs.lib;
                 "-f",
                 "qcow2",
                 "-o",
-                "backing_file=${image}",
+                "backing_file=${image.path}",
+                "-F",
+                "${image.format}",
                 disk_image,
             ]
         )
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index aa3c2b7051f6..0576a3f1def2 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -55,7 +55,10 @@ let
       }
     ];
   }).config;
-  image = "${imageCfg.system.build.amazonImage}/${imageCfg.amazonImage.name}.vhd";
+  image = {
+    path = "${imageCfg.system.build.amazonImage}/${imageCfg.amazonImage.name}.vhd";
+    format = "vpc";
+  };
 
   sshKeys = import ./ssh-keys.nix pkgs;
   snakeOilPrivateKey = sshKeys.snakeOilPrivateKey.text;
diff --git a/nixos/tests/image-contents.nix b/nixos/tests/image-contents.nix
index 90908968a7e2..35a613aa9a10 100644
--- a/nixos/tests/image-contents.nix
+++ b/nixos/tests/image-contents.nix
@@ -23,18 +23,23 @@ let
       }
     ];
   }).config;
-  image = (import ../lib/make-disk-image.nix {
-    inherit pkgs config;
-    lib = pkgs.lib;
+  image = let
     format = "qcow2";
-    contents = [{
-      source = pkgs.writeText "testFile" "contents";
-      target = "/testFile";
-      user = "1234";
-      group = "5678";
-      mode = "755";
-    }];
-  }) + "/nixos.qcow2";
+  in
+  {
+    path = (import ../lib/make-disk-image.nix {
+      inherit pkgs config format;
+      lib = pkgs.lib;
+      contents = [{
+        source = pkgs.writeText "testFile" "contents";
+        target = "/testFile";
+        user = "1234";
+        group = "5678";
+        mode = "755";
+      }];
+    }) + "/nixos.${format}";
+    inherit format;
+  };
 
 in makeEc2Test {
   name = "image-contents";
diff --git a/nixos/tests/openstack-image.nix b/nixos/tests/openstack-image.nix
index 0b57dfb8e7eb..96378cd456bf 100644
--- a/nixos/tests/openstack-image.nix
+++ b/nixos/tests/openstack-image.nix
@@ -9,20 +9,23 @@ with pkgs.lib;
 with import common/ec2.nix { inherit makeTest pkgs; };
 
 let
-  image = (import ../lib/eval-config.nix {
-    inherit system;
-    modules = [
-      ../maintainers/scripts/openstack/openstack-image.nix
-      ../modules/testing/test-instrumentation.nix
-      ../modules/profiles/qemu-guest.nix
-      {
-        # Needed by nixos-rebuild due to lack of network access.
-        system.extraDependencies = with pkgs; [
-          stdenv
-        ];
-      }
-    ];
-  }).config.system.build.openstackImage + "/nixos.qcow2";
+  image = {
+    path = (import ../lib/eval-config.nix {
+      inherit system;
+      modules = [
+        ../maintainers/scripts/openstack/openstack-image.nix
+        ../modules/testing/test-instrumentation.nix
+        ../modules/profiles/qemu-guest.nix
+        {
+          # Needed by nixos-rebuild due to lack of network access.
+          system.extraDependencies = with pkgs; [
+            stdenv
+          ];
+        }
+      ];
+    }).config.system.build.openstackImage + "/nixos.qcow2";
+    format = "qcow2";
+  };
 
   sshKeys = import ./ssh-keys.nix pkgs;
   snakeOilPrivateKey = sshKeys.snakeOilPrivateKey.text;
