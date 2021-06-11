From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: enable PHY_ROCKCHIP_PCIE and PCIE_ROCKCHIP_HOST
Date: Fri, 11 Jun 2021 17:21:02 +0000
Message-ID: <126615.patch.fddc2fb4f6f3@nixpkgs.nixlore.dev>
In-Reply-To: <126615@nixpkgs.nixlore.dev>
References: <126615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126615/commits/fddc2fb4f6f3a13c6ae923accd790f4b35cdfd2f
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes failure to detect NVMe SSD in Rockchip devices like NanoPC-T4.

More details can be seen in:
https://github.com/NixOS/nixos-hardware/pull/259
https://github.com/NixOS/nixpkgs/pull/111034

Signed-off-by: Jakub Sokołowski <jakub@status.im>
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 776a422df735..68c009464882 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -877,6 +877,9 @@ let
       # Keeping it a built-in ensures it will be used if possible.
       FB_SIMPLE = yes;
 
+      # Rockchip PCIe endpoint controller support
+      PHY_ROCKCHIP_PCIE = yes;
+      PCIE_ROCKCHIP_HOST = yes;
     } // optionalAttrs (stdenv.hostPlatform.system == "armv7l-linux") {
       ARM_LPAE = yes;
     };
