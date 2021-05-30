From: "Izzy Lancaster" <avrisaac555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ec2-data: add enable option
Date: Sun, 30 May 2021 01:55:00 +0000
Message-ID: <124925.patch.e139d08b6353@nixpkgs.nixlore.dev>
In-Reply-To: <124925@nixpkgs.nixlore.dev>
References: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925/commits/e139d08b6353e70879a6a9f1e26b4c1cb6eb9ca4
X-GitHub-Login: xenia-foxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ec2-data module is now part of the module list.
---
 nixos/modules/module-list.nix                     |  1 +
 nixos/modules/virtualisation/amazon-config.nix    |  4 +++-
 nixos/modules/virtualisation/ec2-data.nix         | 15 ++++++++-------
 nixos/modules/virtualisation/openstack-config.nix | 10 +++++-----
 4 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5ebce910a55c..ffbe822e9765 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1098,6 +1098,7 @@
   ./virtualisation/container-config.nix
   ./virtualisation/containerd.nix
   ./virtualisation/containers.nix
+  ./virtualisation/ec2-data.nix
   ./virtualisation/nixos-containers.nix
   ./virtualisation/oci-containers.nix
   ./virtualisation/cri-o.nix
diff --git a/nixos/modules/virtualisation/amazon-config.nix b/nixos/modules/virtualisation/amazon-config.nix
index 52a56219eef8..cf5c9b0aae4b 100644
--- a/nixos/modules/virtualisation/amazon-config.nix
+++ b/nixos/modules/virtualisation/amazon-config.nix
@@ -14,7 +14,7 @@ let
 in
 
 {
-  imports = [ ../profiles/headless.nix ./ec2-data.nix ./amazon-init.nix ];
+  imports = [ ../profiles/headless.nix ./amazon-init.nix ];
 
   config = {
 
@@ -27,6 +27,8 @@ in
       }
     ];
 
+    ec2.metadata.enable = true;
+
     boot.growPartition = cfg.hvm;
 
     fileSystems."/" = {
diff --git a/nixos/modules/virtualisation/ec2-data.nix b/nixos/modules/virtualisation/ec2-data.nix
index 1b764e7e4d80..9b40cca0bf68 100644
--- a/nixos/modules/virtualisation/ec2-data.nix
+++ b/nixos/modules/virtualisation/ec2-data.nix
@@ -4,14 +4,15 @@
 
 { config, lib, pkgs, ... }:
 
-with lib;
-
+let
+  cfg = config.ec2.metadata;
+in
 {
-  imports = [
-    (mkRemovedOptionModule [ "ec2" "metadata" ] "")
-  ];
+  options.ec2.metadata = {
+    enable = lib.mkEnableOption "EC2 metadata";
+  };
 
-  config = {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.apply-ec2-data =
       { description = "Apply EC2 Data";
@@ -23,7 +24,7 @@ with lib;
 
         script =
           ''
-            ${optionalString (config.networking.hostName == "") ''
+            ${lib.optionalString (config.networking.hostName == "") ''
               echo "setting host name..."
               if [ -s /etc/ec2-metadata/hostname ]; then
                   ${pkgs.nettools}/bin/hostname $(cat /etc/ec2-metadata/hostname)
diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
index d01e0f23aba1..23ded8172c80 100644
--- a/nixos/modules/virtualisation/openstack-config.nix
+++ b/nixos/modules/virtualisation/openstack-config.nix
@@ -1,7 +1,5 @@
 { pkgs, lib, ... }:
 
-with lib;
-
 let
   metadataFetcher = import ./openstack-metadata-fetcher.nix {
     targetRoot = "/";
@@ -13,11 +11,13 @@ in
     ../profiles/qemu-guest.nix
     ../profiles/headless.nix
     # The Openstack Metadata service exposes data on an EC2 API also.
-    ./ec2-data.nix
     ./amazon-init.nix
   ];
 
   config = {
+    # The Openstack Metadata service exposes data on an EC2 API also.
+    ec2.metadata.enable = true;
+
     fileSystems."/" = {
       device = "/dev/disk/by-label/nixos";
       fsType = "ext4";
@@ -33,11 +33,11 @@ in
     services.openssh = {
       enable = true;
       permitRootLogin = "prohibit-password";
-      passwordAuthentication = mkDefault false;
+      passwordAuthentication = lib.mkDefault false;
     };
 
     # Force getting the hostname from Openstack metadata.
-    networking.hostName = mkDefault "";
+    networking.hostName = lib.mkDefault "";
 
     systemd.services.openstack-init = {
       path = [ pkgs.wget ];
