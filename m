From: "Mark Sagi-Kazar" <mark.sagikazar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vmware-guest: add mptspi kernel module to initrd
Date: Tue, 11 Jan 2022 21:28:28 +0000
Message-ID: <154657.patch.f76af45dda1e@nixpkgs.nixlore.dev>
In-Reply-To: <154657@nixpkgs.nixlore.dev>
References: <154657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154657/commits/f76af45dda1e9e864e4c7bc7f767928407be1338
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by VMware Fusion

See details in nix-community/nixos-generators#132

Signed-off-by: Mark Sagi-Kazar <mark.sagikazar@gmail.com>
(cherry picked from commit 06771b90b2b8ff77d9e33561f9844b934010be09)
---
 nixos/modules/virtualisation/vmware-guest.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 481dedf84054..3caed746ca91 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -27,6 +27,7 @@ in
       message = "VMWare guest is not currently supported on ${pkgs.stdenv.hostPlatform.system}";
     } ];
 
+    boot.initrd.availableKernelModules = [ "mptspi" ];
     boot.initrd.kernelModules = [ "vmw_pvscsi" ];
 
     environment.systemPackages = [ open-vm-tools ];
