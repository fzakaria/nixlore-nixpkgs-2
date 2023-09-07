From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] llvmPackages.bintools-unwrapped: use targetPrefix for variable name like binutils does
Date: Thu, 07 Sep 2023 12:49:05 +0000
Message-ID: <253854.patch.627bb740a9ff@nixpkgs.nixlore.dev>
In-Reply-To: <253854@nixpkgs.nixlore.dev>
References: <253854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253854/commits/627bb740a9ff4ff8d4679eee3474f19aa980be5e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and run nixpkgs-fmt
---
 .../compilers/llvm/common/bintools.nix        | 69 ++++++++++---------
 1 file changed, 36 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index 11d9c6ae5e63..a60060e86891 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -1,45 +1,48 @@
 { lib, runCommand, stdenv, llvm, lld, version, release_version }:
 
 let
-  prefix = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) "${stdenv.targetPlatform.config}-";
-in runCommand "llvm-binutils-${version}" {
+  targetPrefix = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) "${stdenv.targetPlatform.config}-";
+in
+runCommand "llvm-binutils-${version}"
+{
   preferLocalBuild = true;
   passthru = {
     isLLVM = true;
   };
-} (''
-   mkdir -p $out/bin
-   for prog in ${lld}/bin/*; do
-     ln -s $prog $out/bin/${prefix}$(basename $prog)
-   done
-   for prog in ${llvm}/bin/*; do
-     ln -sf $prog $out/bin/${prefix}$(basename $prog)
-   done
+}
+  (''
+    mkdir -p $out/bin
+    for prog in ${lld}/bin/*; do
+      ln -s $prog $out/bin/${targetPrefix}$(basename $prog)
+    done
+    for prog in ${llvm}/bin/*; do
+      ln -sf $prog $out/bin/${targetPrefix}$(basename $prog)
+    done
 
-   llvmBin="${llvm}/bin"
+    llvmBin="${llvm}/bin"
 
-   ln -s $llvmBin/llvm-ar $out/bin/${prefix}ar
-   ln -s $llvmBin/llvm-ar $out/bin/${prefix}dlltool
-   ln -s $llvmBin/llvm-ar $out/bin/${prefix}ranlib
-   ln -s $llvmBin/llvm-cxxfilt $out/bin/${prefix}c++filt
-   ln -s $llvmBin/llvm-dwp $out/bin/${prefix}dwp
-   ln -s $llvmBin/llvm-nm $out/bin/${prefix}nm
-   ln -s $llvmBin/llvm-objcopy $out/bin/${prefix}objcopy
-   ln -s $llvmBin/llvm-objcopy $out/bin/${prefix}strip
-   ln -s $llvmBin/llvm-objdump $out/bin/${prefix}objdump
-   ln -s $llvmBin/llvm-readobj $out/bin/${prefix}readelf
-   ln -s $llvmBin/llvm-size $out/bin/${prefix}size
-   ln -s $llvmBin/llvm-strings $out/bin/${prefix}strings
-   ln -s $llvmBin/llvm-symbolizer $out/bin/${prefix}addr2line
+    ln -s $llvmBin/llvm-ar $out/bin/${targetPrefix}ar
+    ln -s $llvmBin/llvm-ar $out/bin/${targetPrefix}dlltool
+    ln -s $llvmBin/llvm-ar $out/bin/${targetPrefix}ranlib
+    ln -s $llvmBin/llvm-cxxfilt $out/bin/${targetPrefix}c++filt
+    ln -s $llvmBin/llvm-dwp $out/bin/${targetPrefix}dwp
+    ln -s $llvmBin/llvm-nm $out/bin/${targetPrefix}nm
+    ln -s $llvmBin/llvm-objcopy $out/bin/${targetPrefix}objcopy
+    ln -s $llvmBin/llvm-objcopy $out/bin/${targetPrefix}strip
+    ln -s $llvmBin/llvm-objdump $out/bin/${targetPrefix}objdump
+    ln -s $llvmBin/llvm-readobj $out/bin/${targetPrefix}readelf
+    ln -s $llvmBin/llvm-size $out/bin/${targetPrefix}size
+    ln -s $llvmBin/llvm-strings $out/bin/${targetPrefix}strings
+    ln -s $llvmBin/llvm-symbolizer $out/bin/${targetPrefix}addr2line
 
-   if [ -e "$llvmBin/llvm-debuginfod" ]; then
-     ln -s $llvmBin/llvm-debuginfod $out/bin/${prefix}debuginfod
-     ln -s $llvmBin/llvm-debuginfod-find $out/bin/${prefix}debuginfod-find
-   fi
+    if [ -e "$llvmBin/llvm-debuginfod" ]; then
+      ln -s $llvmBin/llvm-debuginfod $out/bin/${targetPrefix}debuginfod
+      ln -s $llvmBin/llvm-debuginfod-find $out/bin/${targetPrefix}debuginfod-find
+    fi
 
-   ln -s ${lld}/bin/lld $out/bin/${prefix}ld
+    ln -s ${lld}/bin/lld $out/bin/${targetPrefix}ld
 
-   # Only >=13 show GNU windres compatible in help
-'' + lib.optionalString (lib.versionAtLeast release_version "13") ''
-   ln -s $llvmBin/llvm-rc $out/bin/${prefix}windres
-'')
+    # Only >=13 show GNU windres compatible in help
+  '' + lib.optionalString (lib.versionAtLeast release_version "13") ''
+    ln -s $llvmBin/llvm-rc $out/bin/${targetPrefix}windres
+  '')
