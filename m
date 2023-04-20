From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: Load qemu profile for Hetzner VMs
Date: Thu, 20 Apr 2023 22:31:35 +0000
Message-ID: <227356.patch.a77df27efecd@nixpkgs.nixlore.dev>
In-Reply-To: <227356@nixpkgs.nixlore.dev>
References: <227356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227356/commits/a77df27efecd3ae1ca9b3fa9169e6946cd579e2c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux offering from Hetzner Cloud is now detected as
'vm-other' by systemd-detect-virt.

Make sure we load the qemu profile, so the machine will boot after
install.
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index a082ed3450e9..b27605690ad7 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -305,7 +305,7 @@ if ($virt eq "parallels") {
 }
 
 # Likewise for QEMU.
-if ($virt eq "qemu" || $virt eq "kvm" || $virt eq "bochs") {
+if ($virt eq "qemu" || $virt eq "kvm" || $virt eq "bochs" || $virt eq "vm-other") {
     push @imports, "(modulesPath + \"/profiles/qemu-guest.nix\")";
 }
 
