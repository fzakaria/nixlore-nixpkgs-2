From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: test all hardened linux packages
Date: Wed, 15 Sep 2021 11:05:02 +0000
Message-ID: <137993.patch.ece216f87d78@nixpkgs.nixlore.dev>
In-Reply-To: <137993@nixpkgs.nixlore.dev>
References: <137993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137993/commits/ece216f87d78812b998dae84860673092153f261
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kernel-generic.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
index 3fdd3995b7aa..bed0dafbc9d8 100644
--- a/nixos/tests/kernel-generic.nix
+++ b/nixos/tests/kernel-generic.nix
@@ -23,13 +23,9 @@ let
         assert "${linuxPackages.kernel.modDirVersion}" in machine.succeed("uname -a")
       '';
   }) args);
-  kernels = pkgs.linuxKernel.vanillaPackages // {
+  kernels = pkgs.linuxKernel.vanillaPackages
+    // pkgs.linuxKernel.hardenedPackages // {
     inherit (pkgs.linuxKernel.packages)
-      linux_4_14_hardened
-      linux_4_19_hardened
-      linux_5_4_hardened
-      linux_5_10_hardened
-
       linux_testing;
   };
 
