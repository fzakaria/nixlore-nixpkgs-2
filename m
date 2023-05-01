From: "Leon Barrett" <Leon.Barrett@sony.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/ec2-nixops: Fix test
Date: Mon, 01 May 2023 17:48:29 +0000
Message-ID: <229330.patch.1ae7a390e868@nixpkgs.nixlore.dev>
In-Reply-To: <229330@nixpkgs.nixlore.dev>
References: <229330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229330/commits/1ae7a390e8689b6cac8111549257f127dc21fb86
X-GitHub-Login: leon-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change fixes the following test:
`nix-build -A nixosTests.ec2-nixops`

I found two issues:
* The image format needed to be specifiable, as this image doesn't use
  the qcow format, which I learned looking at
  https://github.com/NixOS/nixpkgs/pull/187855/files#diff-09f192eca1a391e3ff5b0a1ccc948069943a2d9c5919bf5dda75fb011c36c614R43
* The SSH connection was hanging for me. I found that adding option `-n`
  helped.
---
 nixos/tests/common/ec2.nix | 4 ++--
 nixos/tests/ec2.nix        | 8 +++++---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
index 1a64c464039b..41e1420ec542 100644
--- a/nixos/tests/common/ec2.nix
+++ b/nixos/tests/common/ec2.nix
@@ -3,7 +3,7 @@
 with pkgs.lib;
 
 {
-  makeEc2Test = { name, image, userData, script, hostname ? "ec2-instance", sshPublicKey ? null, meta ? {} }:
+  makeEc2Test = { name, image, userData, script, hostname ? "ec2-instance", imageFormat ? "qcow2", sshPublicKey ? null, meta ? {} }:
     let
       metaData = pkgs.stdenv.mkDerivation {
         name = "metadata";
@@ -38,7 +38,7 @@ with pkgs.lib;
                 "-f",
                 "qcow2",
                 "-F",
-                "qcow2",
+                "${imageFormat}",
                 "-o",
                 "backing_file=${image}",
                 disk_image,
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index e649761d029d..f57ff0607795 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -64,6 +64,7 @@ in {
   boot-ec2-nixops = makeEc2Test {
     name         = "nixops-userdata";
     inherit image;
+    imageFormat = "vpc";  # The .vhd image file is handled by qemu's "vpc" format.
     sshPublicKey = snakeOilPublicKey; # That's right folks! My user's key is also the host key!
 
     userData = ''
@@ -78,7 +79,7 @@ in {
       machine.succeed("grep unknown /etc/ec2-metadata/ami-manifest-path")
 
       # We have no keys configured on the client side yet, so this should fail
-      machine.fail("ssh -o BatchMode=yes localhost exit")
+      machine.fail("ssh -n -o BatchMode=yes localhost exit")
 
       # Let's install our client private key
       machine.succeed("mkdir -p ~/.ssh")
@@ -89,13 +90,14 @@ in {
       machine.succeed("chmod 600 ~/.ssh/id_ed25519")
 
       # We haven't configured the host key yet, so this should still fail
-      machine.fail("ssh -o BatchMode=yes localhost exit")
+      machine.fail("ssh -n -o BatchMode=yes localhost exit")
 
       # Add the host key; ssh should finally succeed
       machine.succeed(
           "echo localhost,127.0.0.1 ${snakeOilPublicKey} > ~/.ssh/known_hosts"
       )
-      machine.succeed("ssh -o BatchMode=yes localhost exit")
+      # ssh's -n option is needed or this call will hang.
+      machine.succeed("ssh -n -o BatchMode=yes localhost exit")
 
       # Test whether the root disk was resized.
       blocks, block_size = map(int, machine.succeed("stat -c %b:%S -f /").split(":"))
