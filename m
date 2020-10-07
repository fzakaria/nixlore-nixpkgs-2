From: "BK1603" <chouhan.shreyansh2702@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_5_7: added ext4 swap fix patch to the kernel
Date: Wed, 07 Oct 2020 01:07:16 +0000
Message-ID: <99915.patch.cee5923348e6@nixpkgs.nixlore.dev>
In-Reply-To: <99915@nixpkgs.nixlore.dev>
References: <99915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99915/commits/cee5923348e6f5c9466522fed7ada8b002fd5c09
X-GitHub-Login: BK1603
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/patches.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 2 files changed, 11 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 8ce1ac2b587c..9cc0a93b705e 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -92,4 +92,14 @@
     name = "mac_nvme_t2";
     patch = ./mac-nvme-t2.patch;
   };
+
+  # https://github.com/NixOS/nixpkgs/issues/91986
+  ext4_iomap_swap_activate = rec {
+    name = "ext4_iomap_swap_activate";
+    patch = fetchpatch {
+      name = name + ".patch";
+      url = "https://lore.kernel.org/lkml/20200904091653.1014334-1-riteshh@linux.ibm.com/raw";
+      sha256 = "1fl34cx9nflnywmym118l7fbzbaz0g1b7q90hmaqm3w5apc8z235";
+    };
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60f13ff9ec37..a7f537f968d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17804,6 +17804,7 @@ in
       kernelPatches.bridge_stp_helper
       kernelPatches.request_key_helper
       kernelPatches.export_kernel_fpu_functions."5.3"
+      kernelPatches.ext4_iomap_swap_activate
     ];
   };
 
