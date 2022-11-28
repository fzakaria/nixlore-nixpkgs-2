From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang: Properly wrap clangd to make it usable
Date: Mon, 28 Nov 2022 10:20:23 +0000
Message-ID: <203434.patch.6c7b97add5dc@nixpkgs.nixlore.dev>
In-Reply-To: <203434@nixpkgs.nixlore.dev>
References: <203434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203434/commits/6c7b97add5dc325896fff211ce1115b5c34ac612
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap the `clangd` executable that's exported by the various `clang`
derivations to take into account the Nix-specific flags. This is
required to make it usable as it won't see the correct headers
otherwise.

A properly wrapped `clangd` is already made available by the
`clang-tools` derivation, but this is quite confusing because most
people will just see that `clangStdenv` ships a broken `clangd` and will
have no clue that another nixpkgs package has the right wrapper to make
it work (see
https://discourse.nixos.org/t/get-clangd-to-find-standard-headers-in-nix-shell/11268/8
or
https://discourse.nixos.org/t/clangd-issues-on-nixos-missing-headers/11115/8
as examples of that confusion).
Since the wrapper is very lightweight, there doesn't seem to be a good
reason for not having it directly in the `clang` derivation.
---
 .../development/compilers/llvm/10/default.nix |  5 ++++
 .../development/compilers/llvm/11/default.nix |  5 ++++
 pkgs/development/compilers/llvm/5/default.nix |  5 ++++
 pkgs/development/compilers/llvm/6/default.nix |  5 ++++
 pkgs/development/compilers/llvm/7/default.nix |  5 ++++
 pkgs/development/compilers/llvm/8/default.nix |  5 ++++
 pkgs/development/compilers/llvm/9/default.nix |  5 ++++
 .../compilers/llvm/common/clangd_wrapper      | 27 +++++++++++++++++++
 .../development/tools/clang-tools/default.nix |  3 +--
 pkgs/development/tools/clang-tools/wrapper    | 27 -------------------
 10 files changed, 63 insertions(+), 29 deletions(-)
 create mode 100755 pkgs/development/compilers/llvm/common/clangd_wrapper
 delete mode 100755 pkgs/development/tools/clang-tools/wrapper

diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
index 10db99e899a9..54a774142e38 100644
--- a/pkgs/development/compilers/llvm/10/default.nix
+++ b/pkgs/development/compilers/llvm/10/default.nix
@@ -42,6 +42,11 @@ let
       mkdir "$rsrc"
       ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+
+      export libc_includes="${lib.getDev stdenv.cc.libc}/include"
+      export libcpp_includes="${targetLlvmLibraries.libcxx}/include/c++/v1"
+      unwrapped=${cc} substituteAll ${../common/clangd_wrapper} $out/bin/clangd
+      chmod +x $out/bin/clangd
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
index ae9b81ac1a1b..65540f7a9db6 100644
--- a/pkgs/development/compilers/llvm/11/default.nix
+++ b/pkgs/development/compilers/llvm/11/default.nix
@@ -44,6 +44,11 @@ let
       mkdir "$rsrc"
       ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+
+      export libc_includes="${lib.getDev stdenv.cc.libc}/include"
+      export libcpp_includes="${targetLlvmLibraries.libcxx}/include/c++/v1"
+      unwrapped=${cc} substituteAll ${../common/clangd_wrapper} $out/bin/clangd
+      chmod +x $out/bin/clangd
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
diff --git a/pkgs/development/compilers/llvm/5/default.nix b/pkgs/development/compilers/llvm/5/default.nix
index 5e08f8545dfe..f3dab6c26ca5 100644
--- a/pkgs/development/compilers/llvm/5/default.nix
+++ b/pkgs/development/compilers/llvm/5/default.nix
@@ -31,6 +31,11 @@ let
       ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
+
+      export libc_includes="${lib.getDev stdenv.cc.libc}/include"
+      export libcpp_includes="${targetLlvmLibraries.libcxx}/include/c++/v1"
+      unwrapped=${cc} substituteAll ${../common/clangd_wrapper} $out/bin/clangd
+      chmod +x $out/bin/clangd
     '';
 
   in {
diff --git a/pkgs/development/compilers/llvm/6/default.nix b/pkgs/development/compilers/llvm/6/default.nix
index a82880f7fe5d..92c4251d7c99 100644
--- a/pkgs/development/compilers/llvm/6/default.nix
+++ b/pkgs/development/compilers/llvm/6/default.nix
@@ -31,6 +31,11 @@ let
       ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
+
+      export libc_includes="${lib.getDev stdenv.cc.libc}/include"
+      export libcpp_includes="${targetLlvmLibraries.libcxx}/include/c++/v1"
+      unwrapped=${cc} substituteAll ${../common/clangd_wrapper} $out/bin/clangd
+      chmod +x $out/bin/clangd
     '';
 
   in {
diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
index f33efb439026..0eacd1c09fbf 100644
--- a/pkgs/development/compilers/llvm/7/default.nix
+++ b/pkgs/development/compilers/llvm/7/default.nix
@@ -42,6 +42,11 @@ let
       mkdir "$rsrc"
       ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+
+      export libc_includes="${lib.getDev stdenv.cc.libc}/include"
+      export libcpp_includes="${targetLlvmLibraries.libcxx}/include/c++/v1"
+      unwrapped=${cc} substituteAll ${../common/clangd_wrapper} $out/bin/clangd
+      chmod +x $out/bin/clangd
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
diff --git a/pkgs/development/compilers/llvm/8/default.nix b/pkgs/development/compilers/llvm/8/default.nix
index 0d604189a19f..0035c2246d0e 100644
--- a/pkgs/development/compilers/llvm/8/default.nix
+++ b/pkgs/development/compilers/llvm/8/default.nix
@@ -42,6 +42,11 @@ let
       mkdir "$rsrc"
       ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+
+      export libc_includes="${lib.getDev stdenv.cc.libc}/include"
+      export libcpp_includes="${targetLlvmLibraries.libcxx}/include/c++/v1"
+      unwrapped=${cc} substituteAll ${../common/clangd_wrapper} $out/bin/clangd
+      chmod +x $out/bin/clangd
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
diff --git a/pkgs/development/compilers/llvm/9/default.nix b/pkgs/development/compilers/llvm/9/default.nix
index 95e05c969cdf..c190e6c17db1 100644
--- a/pkgs/development/compilers/llvm/9/default.nix
+++ b/pkgs/development/compilers/llvm/9/default.nix
@@ -42,6 +42,11 @@ let
       mkdir "$rsrc"
       ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+
+      export libc_includes="${lib.getDev stdenv.cc.libc}/include"
+      export libcpp_includes="${targetLlvmLibraries.libcxx}/include/c++/v1"
+      unwrapped=${cc} substituteAll ${../common/clangd_wrapper} $out/bin/clangd
+      chmod +x $out/bin/clangd
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
diff --git a/pkgs/development/compilers/llvm/common/clangd_wrapper b/pkgs/development/compilers/llvm/common/clangd_wrapper
new file mode 100755
index 000000000000..1008023fdc0d
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clangd_wrapper
@@ -0,0 +1,27 @@
+#!/bin/sh
+
+buildcpath() {
+  local path after
+  while (( $# )); do
+    case $1 in
+        -isystem)
+            shift
+            path=$path${path:+':'}$1
+            ;;
+        -idirafter)
+            shift
+            after=$after${after:+':'}$1
+            ;;
+    esac
+    shift
+  done
+  echo $path${after:+':'}$after
+}
+
+export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
+                                               $(<@clang@/nix-support/libc-cflags)):@clang@/resource-root/include
+export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
+                                                                                      $(<@clang@/nix-support/libcxx-cxxflags) \
+                                                                                      $(<@clang@/nix-support/libc-cflags)):@clang@/resource-root/include
+
+exec -a "$0" @unwrapped@/bin/$(basename $0) "$@"
diff --git a/pkgs/development/tools/clang-tools/default.nix b/pkgs/development/tools/clang-tools/default.nix
index b259b683dde7..50f778f17fa4 100644
--- a/pkgs/development/tools/clang-tools/default.nix
+++ b/pkgs/development/tools/clang-tools/default.nix
@@ -39,8 +39,7 @@ in stdenv.mkDerivation {
       exit 1
     fi
 
-    substituteAll ${./wrapper} $out/bin/clangd
-    chmod +x $out/bin/clangd
+    ln -s $unwrapped/bin/clangd $out/bin/
 
     runHook postInstall
   '';
diff --git a/pkgs/development/tools/clang-tools/wrapper b/pkgs/development/tools/clang-tools/wrapper
deleted file mode 100755
index 1008023fdc0d..000000000000
--- a/pkgs/development/tools/clang-tools/wrapper
+++ /dev/null
@@ -1,27 +0,0 @@
-#!/bin/sh
-
-buildcpath() {
-  local path after
-  while (( $# )); do
-    case $1 in
-        -isystem)
-            shift
-            path=$path${path:+':'}$1
-            ;;
-        -idirafter)
-            shift
-            after=$after${after:+':'}$1
-            ;;
-    esac
-    shift
-  done
-  echo $path${after:+':'}$after
-}
-
-export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
-                                               $(<@clang@/nix-support/libc-cflags)):@clang@/resource-root/include
-export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
-                                                                                      $(<@clang@/nix-support/libcxx-cxxflags) \
-                                                                                      $(<@clang@/nix-support/libc-cflags)):@clang@/resource-root/include
-
-exec -a "$0" @unwrapped@/bin/$(basename $0) "$@"
