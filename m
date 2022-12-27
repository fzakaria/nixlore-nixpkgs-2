From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.kernels.linux_6_1: enable MGLRU
Date: Tue, 27 Dec 2022 14:33:17 +0000
Message-ID: <207975.patch.98d2b4670ff7@nixpkgs.nixlore.dev>
In-Reply-To: <207975@nixpkgs.nixlore.dev>
References: <207975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207975/commits/98d2b4670ff72ebda3a5509bcfc04a52c85b1b88
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c.f. https://www.kernel.org/doc/html/next/admin-guide/mm/multigen_lru.html
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 5ac3a827f686..e500e9b9f3bc 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -954,6 +954,10 @@ let
 
       # Fresh toolchains frequently break -Werror build for minor issues.
       WERROR = whenAtLeast "5.15" no;
+
+      # https://www.kernel.org/doc/html/next/admin-guide/mm/multigen_lru.html
+      LRU_GEN            = whenAtLeast "6.1" yes;
+      LRU_GEN_ENABLED    = whenAtLeast "6.1" yes;
     } // optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-linux") {
       # Enable CPU/memory hotplug support
       # Allows you to dynamically add & remove CPUs/memory to a VM client running NixOS without requiring a reboot
