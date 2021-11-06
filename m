From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] linuxPackages.xmm7360-pci: set minimum kernel version
Date: Sat, 06 Nov 2021 11:17:46 +0000
Message-ID: <144858.patch.67cbbfd8d57a@nixpkgs.nixlore.dev>
In-Reply-To: <144858@nixpkgs.nixlore.dev>
References: <144858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144858/commits/67cbbfd8d57aa50fab29337264bcba780c28d59d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on 4.9; works on 4.14.
---
 pkgs/os-specific/linux/xmm7360-pci/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/xmm7360-pci/default.nix b/pkgs/os-specific/linux/xmm7360-pci/default.nix
index 221bde981b65..6a589ff889c3 100644
--- a/pkgs/os-specific/linux/xmm7360-pci/default.nix
+++ b/pkgs/os-specific/linux/xmm7360-pci/default.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation rec {
     license = licenses.isc;
     maintainers = with maintainers; [ flokli hexa ];
     platforms = platforms.linux;
-    broken = kernel.kernelAtLeast "5.14";
+    broken = kernel.kernelOlder "4.10" || kernel.kernelAtLeast "5.14";
   };
 }
