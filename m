From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] linuxPackages.rtl8812au: mark broken on Linux 5.15
Date: Sat, 06 Nov 2021 11:17:44 +0000
Message-ID: <144858.patch.fd7faeb2ff22@nixpkgs.nixlore.dev>
In-Reply-To: <144858@nixpkgs.nixlore.dev>
References: <144858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144858/commits/fd7faeb2ff22f00b33847572c4dda7e2c572d817
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gordboy/rtl8812au-5.9.3.2/issues/27
---
 pkgs/os-specific/linux/rtl8812au/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
index 7fa5ee42670d..1aab3e03cd95 100644
--- a/pkgs/os-specific/linux/rtl8812au/default.nix
+++ b/pkgs/os-specific/linux/rtl8812au/default.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     platforms = platforms.linux;
     maintainers = with maintainers; [ fortuneteller2k ];
-    broken = kernel.kernelOlder "4.10" || kernel.isHardened;
+    broken = kernel.kernelOlder "4.10" || kernel.kernelAtLeast "5.15" || kernel.isHardened;
   };
 }
