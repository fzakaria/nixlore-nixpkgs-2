From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] llvmPackages_{12,13,14,15,16,17,18,git}.libunwind: provide .pc files
Date: Thu, 21 Sep 2023 22:34:33 +0000
Message-ID: <256590.patch.89002d827762@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/89002d8277628f6b63c35d95b1c34697ee116420
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides compatibility with GNU libunwind for packages that expect to
locate it via pkg-config.
---
 .../compilers/llvm/common/libunwind/default.nix    | 14 ++++++++++++--
 .../compilers/llvm/common/libunwind/libunwind.pc   | 10 ++++++++++
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/common/libunwind/libunwind.pc

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 515914e6acb6..87e1c3b0c710 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -46,7 +46,17 @@ let
     cd ../runtimes
   '';
 
-  postInstall = lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin) ''
+  postInstall = ''
+    # GNU libunwind ships pkg-config files, which some packages expect to use to find libunwind.
+    # Upstream issue: https://github.com/llvm/llvm-project/issues/84662
+    mkdir -p ''${!outputDev}/lib/pkgconfig
+    substitute ${./libunwind.pc} ''${!outputDev}/lib/pkgconfig/libunwind.pc \
+      --subst-var version \
+      --subst-var-by CMAKE_INSTALL_PREFIX $out \
+      --subst-var-by CMAKE_INSTALL_FULL_INCLUDEDIR ''${!outputDev}/include \
+      --subst-var-by CMAKE_INSTALL_FULL_LIBDIR ''${!outputLib}/lib
+  ''
+  + lib.optionalString ((lib.versionAtLeast release_version "15") && enableShared && !stdenv.hostPlatform.isDarwin) ''
     # libcxxabi wants to link to libunwind_shared.so (?).
     ln -s $out/lib/libunwind.so $out/lib/libunwind_shared.so
   '';
@@ -82,6 +92,6 @@ stdenv.mkDerivation (rec {
     '';
   };
 } // (if postUnpack != "" then { inherit postUnpack; } else {})
-  // (if (lib.versionAtLeast release_version "15") then { inherit postInstall; } else {})
+  // (if postInstall != "" then { inherit postInstall; } else {})
   // (if prePatch != "" then { inherit prePatch; } else {})
   // (if postPatch != "" then { inherit postPatch; } else {}))
diff --git a/pkgs/development/compilers/llvm/common/libunwind/libunwind.pc b/pkgs/development/compilers/llvm/common/libunwind/libunwind.pc
new file mode 100644
index 000000000000..440f48eae019
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/libunwind/libunwind.pc
@@ -0,0 +1,10 @@
+prefix=@CMAKE_INSTALL_PREFIX@
+exec_prefix=${prefix}
+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+
+Name: libunwind
+Description: An implementation of the HP libunwind interface
+Version: @version@
+Cflags: -I${includedir}
+Libs: -L${libdir} -lunwind
