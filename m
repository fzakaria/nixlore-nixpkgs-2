From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/netboot: use raw initialRamdisk
Date: Mon, 25 Jul 2022 18:28:26 +0000
Message-ID: <182853.patch.5a714e60ddb9@nixpkgs.nixlore.dev>
In-Reply-To: <182853@nixpkgs.nixlore.dev>
References: <182853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182853/commits/5a714e60ddb9e147d2b23efd1e5ceb43483cdaa8
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents wrapping images with uboot twice.
---
 nixos/modules/installer/netboot/netboot.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index fed6a7c37287..6d3b952cf02b 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -81,9 +81,9 @@ with lib;
 
 
     # Create the initrd
-    system.build.netbootRamdisk = pkgs.makeInitrdNG {
+    system.build.netbootRawRamdisk = pkgs.makeInitrdNG {
       inherit (config.boot.initrd) compressor;
-      prepend = [ "${config.system.build.initialRamdisk}/initrd" ];
+      prepend = [ "${config.system.build.rawInitialRamdisk}/initrd" ];
 
       contents =
         [ { object = config.system.build.squashfsStore;
@@ -92,6 +92,11 @@ with lib;
         ];
     };
 
+    system.build.netbootRamdisk = pkgs.wrapInitrd {
+      rawInitialRamdisk = config.system.build.netbootRawRamdisk;
+      inherit (config.boot.initrd) compressor;
+    };
+
     system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" ''
       #!ipxe
       # Use the cmdline variable to allow the user to specify custom kernel params
