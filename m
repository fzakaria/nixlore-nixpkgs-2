From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: fix 32-bits assert for memorySize
Date: Sat, 27 May 2023 15:20:29 +0000
Message-ID: <234455.patch.09d102278285@nixpkgs.nixlore.dev>
In-Reply-To: <234455@nixpkgs.nixlore.dev>
References: <234455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234455/commits/09d102278285e4a8917cb94de4d578243b57f2d3
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be an implication, rather than &&.
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index da1fea808233..388ba8168456 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -894,7 +894,7 @@ in
               '';
           }
         ])) ++ [
-          { assertion = pkgs.stdenv.hostPlatform.is32bit && cfg.memorySize < 2047;
+          { assertion = pkgs.stdenv.hostPlatform.is32bit -> cfg.memorySize < 2047;
             message = ''
               virtualisation.memorySize is above 2047, but qemu is only able to allocate 2047MB RAM on 32bit max.
             '';
