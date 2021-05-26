From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: enable PCIE_ROCKCHIP_EP
Date: Wed, 26 May 2021 03:40:22 +0000
Message-ID: <124450.patch.6277a730981a@nixpkgs.nixlore.dev>
In-Reply-To: <124450@nixpkgs.nixlore.dev>
References: <124450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124450/commits/6277a730981ac5c9ef7934009f5a80c23c560720
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 776a422df735..8161bc9f85f9 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -877,6 +877,8 @@ let
       # Keeping it a built-in ensures it will be used if possible.
       FB_SIMPLE = yes;
 
+      # Rockchip PCIe endpoint controller
+      PCIE_ROCKCHIP_EP = yes;
     } // optionalAttrs (stdenv.hostPlatform.system == "armv7l-linux") {
       ARM_LPAE = yes;
     };
