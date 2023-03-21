From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxManualConfig: add pahole to moduleBuildDependencies
Date: Tue, 21 Mar 2023 11:22:59 +0000
Message-ID: <222337.patch.993e83123fd4@nixpkgs.nixlore.dev>
In-Reply-To: <222337@nixpkgs.nixlore.dev>
References: <222337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222337/commits/993e83123fd4df61e60bf44ed3382543f7103e4a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be needed for out-of-tree module builds since d57568fcad7.
We do not yet understand why, but this will unblock the channels while
we figure it out.

Fixes: d57568fcad7 ("linuxManualConfig: install GDB scripts")
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 4c5ec86b1e6a..46407eccf057 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -58,6 +58,7 @@ let
 
   # Dependencies that are required to build kernel modules
   moduleBuildDependencies = [
+    pahole
     perl
     libelf
     # module makefiles often run uname commands to find out the kernel version
