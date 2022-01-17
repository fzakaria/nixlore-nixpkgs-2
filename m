From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/virtualisation/linode-image: Trim comments
Date: Mon, 17 Jan 2022 22:33:43 +0000
Message-ID: <155426.patch.3245774c9dc9@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426/commits/3245774c9dc903cce1ae11c09fa24c13f84e9439
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trim the comments in the `linode-config.nix` file, removing some blank
line comments and additional leading comment characters for others.
---
 .../modules/virtualisation/linode-config.nix  | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
index 4466d01ba7ce..4fd224efc91a 100644
--- a/nixos/modules/virtualisation/linode-config.nix
+++ b/nixos/modules/virtualisation/linode-config.nix
@@ -3,7 +3,7 @@ with lib;
 {
   imports = [ ../profiles/qemu-guest.nix ];
 
-  ### Allow Root logins only using SSH keys
+  # Allow Root logins only using SSH keys
   services.openssh = {
     enable = true;
 
@@ -11,16 +11,14 @@ with lib;
     passwordAuthentication = mkDefault false;
   };
 
-  ### Set networking config
-  #
+  # Set networking config
   networking = {
     usePredictableInterfaceNames = false;
     useDHCP = false;
     interfaces.eth0.useDHCP = true;
   };
 
-  ### Install diagnostic tools for Linode support
-  #
+  # Install diagnostic tools for Linode support
   environment.systemPackages = with pkgs; [
     inetutils
     mtr
@@ -35,12 +33,10 @@ with lib;
 
   swapDevices = mkDefault [{ device = "/dev/sdb"; }];
 
-  ### Enable LISH and Linode Booting w/ GRUB
-  #
+  # Enable LISH and Linode Booting w/ GRUB
   boot = {
-    ### Add Required Kernel Modules
+    # Add Required Kernel Modules
     # NOTE: These are not documented in the install guide
-    #
     initrd.availableKernelModules = [
       "virtio_pci"
       "virtio_scsi"
@@ -48,15 +44,13 @@ with lib;
       "sd_mod"
     ];
 
-    ### Set Up LISH Serial Connection
-    #
+    # Set Up LISH Serial Connection
     kernelParams = [ "console=ttyS0,19200n8" ];
     kernelModules = [ "virtio_net" ];
 
     loader = {
-      ### Increase Timeout to Allow LISH Connection
+      # Increase Timeout to Allow LISH Connection
       # NOTE: The image generator tries to set a timeout of 0, so we must force
-      #
       timeout = lib.mkForce 10;
 
       grub = {
