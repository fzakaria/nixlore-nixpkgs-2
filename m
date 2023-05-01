From: "Mark Ruvald Pedersen" <mped@demant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virt: proxmox-image: Don't insist on KVM for QEMU for building image
Date: Mon, 01 May 2023 20:18:44 +0000
Message-ID: <229361.patch.e6763c8848eb@nixpkgs.nixlore.dev>
In-Reply-To: <229361@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361/commits/e6763c8848eba638cb6098bf105030c16a88c833
X-GitHub-Login: mped-oticon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to *build* VM images without considering the build-host's
capabilities.

QEMU comes in two flavors: Software-emulated and hw-accelerated via KVM.

KVM is nice *when* your CPU and OS supports it, otherwise a hassle for
insulated systems which don't have (access to) CPU
virtualization extensions -- e.g. Docker.

NixOS-generators relies on nixpkgs's virtualization definitions, which
includes how to build proxmox vma images. This defaults, annoyingly, to
use qemu_kvm.

The benefit of using KVM here is small: A small performance improvement
at cost of portability and reproducibility.
Primarily nixos-generators *builds* images rather than *runs* images
(albeit briefly).
---
 nixos/modules/virtualisation/proxmox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index c66a4f178ec7..491d6f659d01 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -170,7 +170,7 @@ with lib;
       inherit partitionTableType;
       postVM = let
         # Build qemu with PVE's patch that adds support for the VMA format
-        vma = (pkgs.qemu_kvm.override {
+        vma = (pkgs.qemu.override {
           alsaSupport = false;
           pulseSupport = false;
           sdlSupport = false;
