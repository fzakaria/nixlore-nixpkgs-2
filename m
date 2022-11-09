From: "Alan Strohm" <astrohm@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/proxmox-lxc: add an option to set the fileName for the tarball
Date: Wed, 09 Nov 2022 02:14:07 +0000
Message-ID: <200325.patch.feace24b6996@nixpkgs.nixlore.dev>
In-Reply-To: <200325@nixpkgs.nixlore.dev>
References: <200325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200325/commits/feace24b6996952d415508cc6736a07f3d2792cc
X-GitHub-Login: alan-strohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/proxmox-lxc.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
index 3d966d725a9a..cddde6605d5d 100644
--- a/nixos/modules/virtualisation/proxmox-lxc.nix
+++ b/nixos/modules/virtualisation/proxmox-lxc.nix
@@ -1,4 +1,4 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, stdenv, ... }:
 
 with lib;
 
@@ -29,6 +29,13 @@ with lib;
         populated by proxmox.
       '';
     };
+    fileName = mkOption {
+      type = types.str;
+      default = "nixos-system-${stdenv.hostPlatform.system}";
+      description = lib.mdDoc ''
+        The file name of the resulting tarball.
+      '';
+    };
   };
 
   config =
@@ -37,6 +44,8 @@ with lib;
     in
     {
       system.build.tarball = pkgs.callPackage ../../lib/make-system-tarball.nix {
+        fileName = cfg.fileName;
+
         storeContents = [{
           object = config.system.build.toplevel;
           symlink = "none";
