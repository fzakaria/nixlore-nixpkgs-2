From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] libunwind: use llvmPackages.libunwind on Darwin
Date: Thu, 21 Sep 2023 22:34:37 +0000
Message-ID: <256590.patch.fd367dc5f13e@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/fd367dc5f13ea205e35a5ca7d3bc2fb6f2dceb65
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-sdk-11.0/libunwind.nix       | 24 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix
deleted file mode 100644
index 885780eba75c..000000000000
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenvNoCC, buildPackages, MacOSX-SDK }:
-
-stdenvNoCC.mkDerivation {
-  pname = "libunwind";
-  version = MacOSX-SDK.version;
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  nativeBuildInputs = [ buildPackages.darwin.checkReexportsHook ];
-
-  installPhase = ''
-    mkdir -p $out/include/mach-o
-
-    cp \
-      ${MacOSX-SDK}/usr/include/libunwind.h \
-      ${MacOSX-SDK}/usr/include/unwind.h \
-      $out/include
-
-    cp \
-      ${MacOSX-SDK}/usr/include/mach-o/compact_unwind_encoding.h \
-      $out/include/mach-o
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2395bd63642f..06ea657e1341 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22960,7 +22960,7 @@ with pkgs;
   };
 
   libunwind =
-    if stdenv.isDarwin then darwin.libunwind
+    if stdenv.isDarwin then llvmPackages.libunwind
     else if stdenv.hostPlatform.system == "riscv32-linux" then llvmPackages_14.libunwind
     else callPackage ../development/libraries/libunwind { };
 
