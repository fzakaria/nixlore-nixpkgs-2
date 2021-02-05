From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enable spice usb redirection when libvirtd is enabled
Date: Fri, 05 Feb 2021 16:57:07 +0000
Message-ID: <112051.patch.3535b644de8e@nixpkgs.nixlore.dev>
In-Reply-To: <112051@nixpkgs.nixlore.dev>
References: <112051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112051/commits/3535b644de8ea8e122795443b35d2c794722e15e
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows virt-manager to just work when libvirtd is enabled.

Fixes #106594
---
 nixos/modules/virtualisation/libvirtd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 1d6a9457dde4..eb9bd849edcc 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -169,6 +169,9 @@ in {
       source = "/run/${dirName}/nix-helpers/qemu-bridge-helper";
     };
 
+    # required for usb redirection in virt manager
+    virtualisation.spiceUSBRedirection.enable = lib.mkDefault true;
+
     systemd.packages = [ pkgs.libvirt ];
 
     systemd.services.libvirtd-config = {
