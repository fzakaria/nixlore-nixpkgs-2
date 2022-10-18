From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxHeaders: use elf-header from build packages
Date: Tue, 18 Oct 2022 00:28:40 +0000
Message-ID: <196502.patch.4b73e231f9bb@nixpkgs.nixlore.dev>
In-Reply-To: <196502@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502/commits/4b73e231f9bb41a2fbc7720923715899b26bdb97
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splicing does not work correctly here, so elf-header was being
pulled from the host packages. It must be pulled from the build
packages since it is used by the HOSTCC for build-time tools.

Note that using buildPackages here causes infinite recursion.

Fixes darwin -> linux-mips cross-compilation of linuxHeaders.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93554e795c6c..1dd4b4b71133 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24853,7 +24853,7 @@ with pkgs;
   lkl = callPackage ../applications/virtualization/lkl { };
   lklWithFirewall = callPackage ../applications/virtualization/lkl { firewallSupport = true; };
 
-  inherit (callPackages ../os-specific/linux/kernel-headers { })
+  inherit (callPackages ../os-specific/linux/kernel-headers { inherit (pkgsBuildBuild) elf-header; })
     linuxHeaders makeLinuxHeaders;
 
   klibc = callPackage ../os-specific/linux/klibc { };
