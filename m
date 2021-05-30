From: "Izzy Lancaster" <avrisaac555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] module-list: add amazon-init & amazon-config
Date: Sun, 30 May 2021 01:55:02 +0000
Message-ID: <124925.patch.a3a727922cfd@nixpkgs.nixlore.dev>
In-Reply-To: <124925@nixpkgs.nixlore.dev>
References: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925/commits/a3a727922cfd34d5ff048c66a9ea770aed1313cc
X-GitHub-Login: xenia-foxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                     |  2 ++
 nixos/modules/virtualisation/amazon-config.nix    |  3 +--
 nixos/modules/virtualisation/amazon-image.nix     |  2 --
 nixos/modules/virtualisation/amazon-init.nix      | 13 ++-----------
 nixos/modules/virtualisation/openstack-config.nix |  3 +--
 nixos/tests/amazon-init-shell.nix                 |  3 ++-
 6 files changed, 8 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ffbe822e9765..8aeec5b32d07 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1108,6 +1108,8 @@
   ./virtualisation/lxc.nix
   ./virtualisation/lxcfs.nix
   ./virtualisation/lxd.nix
+  ./virtualisation/amazon-config.nix
+  ./virtualisation/amazon-init.nix
   ./virtualisation/amazon-options.nix
   ./virtualisation/hyperv-guest.nix
   ./virtualisation/kvmgt.nix
diff --git a/nixos/modules/virtualisation/amazon-config.nix b/nixos/modules/virtualisation/amazon-config.nix
index 9a82a4ba409b..7e20f6c9de74 100644
--- a/nixos/modules/virtualisation/amazon-config.nix
+++ b/nixos/modules/virtualisation/amazon-config.nix
@@ -12,8 +12,6 @@ let
 in
 
 {
-  imports = [ ./amazon-init.nix ];
-
   config = lib.mkIf cfg.enable {
     assertions = [
       { assertion = cfg.hvm;
@@ -25,6 +23,7 @@ in
     ];
 
     ec2.metadata.enable = true;
+    virtualization.amazon-init.enable = true;
 
     profiles.headless.enable = true;
     profiles.headless.serial.enable = true;
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index aa016946edcc..b11da8a439a9 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -4,7 +4,5 @@
 { ... }:
 
 {
-  imports = [ ./amazon-config.nix ];
-
   config.ec2.enable = true;
 }
diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 4f2f8df90eb8..b2bad1352bcc 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -1,7 +1,5 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
   cfg = config.virtualisation.amazon-init;
 
@@ -55,18 +53,11 @@ let
     nixos-rebuild switch
   '';
 in {
-
   options.virtualisation.amazon-init = {
-    enable = mkOption {
-      default = true;
-      type = types.bool;
-      description = ''
-        Enable or disable the amazon-init service.
-      '';
-    };
+    enable = lib.mkEnableOption "the amazon-init service";
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.amazon-init = {
       inherit script;
       description = "Reconfigure the system from EC2 userdata on startup";
diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
index 23ded8172c80..f3ed72d2a1cf 100644
--- a/nixos/modules/virtualisation/openstack-config.nix
+++ b/nixos/modules/virtualisation/openstack-config.nix
@@ -10,13 +10,12 @@ in
   imports = [
     ../profiles/qemu-guest.nix
     ../profiles/headless.nix
-    # The Openstack Metadata service exposes data on an EC2 API also.
-    ./amazon-init.nix
   ];
 
   config = {
     # The Openstack Metadata service exposes data on an EC2 API also.
     ec2.metadata.enable = true;
+    virtualisation.amazon-init.enable = true;
 
     fileSystems."/" = {
       device = "/dev/disk/by-label/nixos";
diff --git a/nixos/tests/amazon-init-shell.nix b/nixos/tests/amazon-init-shell.nix
index f9268b2f3a00..76192c620283 100644
--- a/nixos/tests/amazon-init-shell.nix
+++ b/nixos/tests/amazon-init-shell.nix
@@ -20,7 +20,8 @@ makeTest {
   };
   machine = { ... }:
   {
-    imports = [ ../modules/profiles/headless.nix ../modules/virtualisation/amazon-init.nix ];
+    imports = [ ../modules/profiles/headless.nix ];
+    virtualisation.amazon-init.enable = true;
     services.openssh.enable = true;
     networking.hostName = "";
     environment.etc."ec2-metadata/user-data" = {
