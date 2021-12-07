From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kernel: Fix overriding
Date: Tue, 07 Dec 2021 20:51:45 +0000
Message-ID: <149455.patch.f0fec8ecf0fc@nixpkgs.nixlore.dev>
In-Reply-To: <149455@nixpkgs.nixlore.dev>
References: <149455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149455/commits/f0fec8ecf0fca3f90f329414f14f168e69f15d1c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was reported in https://github.com/NixOS/nixpkgs/issues/111504 but
further complicated in https://github.com/NixOS/nixpkgs/pull/121518

This should clean it up
---
 pkgs/os-specific/linux/kernel/generic.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index bca6554ca2ae..48e231475d85 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -204,16 +204,10 @@ let
     inherit commonStructuredConfig structuredExtraConfig extraMakeFlags isZen isHardened isLibre modDirVersion;
     isXen = lib.warn "The isXen attribute is deprecated. All Nixpkgs kernels that support it now have Xen enabled." true;
     passthru = kernel.passthru // (removeAttrs passthru [ "passthru" ]);
-    tests = let
-      overridableKernel = finalKernel // {
-        override = args:
-          lib.warn (
-            "override is stubbed for NixOS kernel tests, not applying changes these arguments: "
-            + toString (lib.attrNames (if lib.isAttrs args then args else args {}))
-          ) overridableKernel;
-      };
-    in [ (nixosTests.kernel-generic.testsForKernel overridableKernel) ] ++ kernelTests;
+    tests = [ (nixosTests.kernel-generic.testsForKernel finalKernel) ] ++ kernelTests;
   };
 
-  finalKernel = lib.extendDerivation true passthru kernel;
+  finalKernel = kernel.overrideAttrs (old: {
+    passthru = old.passthru // passthru;
+  });
 in finalKernel
