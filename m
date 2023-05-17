From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.kernels: remove CVE-2023-32233 patch from up-to-date kernels
Date: Wed, 17 May 2023 16:00:35 +0000
Message-ID: <232455.patch.1071529f67f1@nixpkgs.nixlore.dev>
In-Reply-To: <232455@nixpkgs.nixlore.dev>
References: <232455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232455/commits/1071529f67f12823924bc37cefaaa0eabd6c75d1
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index c44b5b3e7384..59678b6bab2f 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -54,11 +54,6 @@ let
       };
       kernelPatches = kernel.kernelPatches ++ [
         kernelPatches.hardened.${kernel.meta.branch}
-      ] ++ lib.optionals (lib.versionAtLeast version "5.15") [
-        # Needed as long as hardened kernels are behind the first patch release
-        # containing the fix for CVE-2023-32233. Can most likely be removed after the
-        # next hardened kernel update.
-        kernelPatches.CVE-2023-32233
       ];
       isHardened = true;
   };
@@ -120,7 +115,6 @@ in {
         [ kernelPatches.bridge_stp_helper
           kernelPatches.request_key_helper
           kernelPatches.modinst_arg_list_too_long
-          kernelPatches.CVE-2023-32233
         ];
     };
 
@@ -129,7 +123,6 @@ in {
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
         kernelPatches.rtl8761b_support
-        kernelPatches.CVE-2023-32233
       ];
     };
 
@@ -145,7 +138,6 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
-        kernelPatches.CVE-2023-32233
       ];
     };
 
@@ -190,7 +182,6 @@ in {
         kernelPatches.make-maple-state-reusable-after-mas_empty_area
         kernelPatches.fix-em-ice-bonding
         kernelPatches.export-rt-sched-migrate
-        kernelPatches.CVE-2023-32233
       ];
     };
 
