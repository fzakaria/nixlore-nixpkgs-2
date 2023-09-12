From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] freebsd.stand-efi: pass through buildPlatform
Date: Tue, 12 Sep 2023 18:30:06 +0000
Message-ID: <254801.patch.16ea368536c4@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/16ea368536c4e7b2035fe465dc4cbef9a2589878
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/stand-efi.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/stand-efi.nix b/pkgs/os-specific/bsd/freebsd/stand-efi.nix
index 001dc3bcf0c6..ade0bfd35378 100644
--- a/pkgs/os-specific/bsd/freebsd/stand-efi.nix
+++ b/pkgs/os-specific/bsd/freebsd/stand-efi.nix
@@ -17,10 +17,13 @@ mkDerivation {
     "OBJCOPY=${lib.getBin buildPackages.binutils-unwrapped}/bin/${buildPackages.binutils-unwrapped.targetPrefix}objcopy"
   ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no"
   ++ lib.optionals (true && stdenv.targetPlatform.isx86_64) [
-    "LIBS32=${lib.getLib ((import ../../../.. { crossSystem = {
-      config = "i686-${hostVersion}";
-      useLLVM = true;
-    };}).llvmPackages_16.libunwind.override { enableShared = false; })}/lib"
+    "LIBS32=${lib.getLib ((import ../../../.. {
+      crossSystem = {
+        config = "i686-${hostVersion}";
+        useLLVM = true;
+      };
+      localSystem = stdenv.buildPlatform;
+    }).llvmPackages_16.libunwind.override { enableShared = false; })}/lib"
   ]
   ;
 
