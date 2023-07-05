From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wasilibc: allow enabling experimental threads support
Date: Wed, 05 Jul 2023 18:36:12 +0000
Message-ID: <241739.patch.9828e38e334e@nixpkgs.nixlore.dev>
In-Reply-To: <241739@nixpkgs.nixlore.dev>
References: <241739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241739/commits/9828e38e334ee927558f0155c507f0df4f36007f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an experimental new feature in wasilibc which also allows
enabling threads in libcxx* as a consequence. This is wired up using
passthru.hasThreads. It is disabled by default (as it is experimental
still), but overlaying wasilibc to turn on the flag should allow using
it.

See also:
- https://github.com/WebAssembly/wasi-sdk/pull/274
- https://github.com/WebAssembly/wasi-sdk/pull/301
- https://github.com/WebAssembly/wasi-sdk/pull/314

Flags for libc++abi are copied from wasi-sdk.

The BULK_MEMORY_SOURCES is dropped, as it no longer needs to be set to
be empty to compile firefox. With it set, the build of wasilibc would
fail if enableThreads is true.

Test using

  (import ./. {
    overlays = [
      (self: super: {
        wasilibc = super.wasilibc.override { enableThreads = true; };
      })
    ];
  }).wasilibc.tests.simple-c-cxx-binaries
---
 .../compilers/llvm/16/libcxx/default.nix      |  2 +-
 .../compilers/llvm/16/libcxxabi/default.nix   | 22 ++++++++++++++-----
 .../libraries/wasilibc/default.nix            | 13 +++++++----
 3 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
index 78cd632024cd..fb2d9b7df185 100644
--- a/pkgs/development/compilers/llvm/16/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxx/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
       # libcxx appears to require unwind and doesn't pull it in via other means.
       "-DLIBCXX_ADDITIONAL_LIBRARIES=unwind"
     ] ++ lib.optionals stdenv.hostPlatform.isWasm [
-      "-DLIBCXX_ENABLE_THREADS=OFF"
+      "-DLIBCXX_ENABLE_THREADS=${if stdenv.cc.libc.hasThreads then "ON" else "OFF"}"
       "-DLIBCXX_ENABLE_FILESYSTEM=OFF"
       "-DLIBCXX_ENABLE_EXCEPTIONS=OFF"
       "-DUNIX=ON" # Required otherwise libc++ fails to detect the correct linker
diff --git a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
index 7cd75c58359a..95d9dd7804b6 100644
--- a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
@@ -71,12 +71,22 @@ stdenv.mkDerivation rec {
     # pkgsLLVM.libcxxabi (which uses clangNoCompilerRtWithLibc).
     "-DCMAKE_EXE_LINKER_FLAGS=-nostdlib"
     "-DCMAKE_SHARED_LINKER_FLAGS=-nostdlib"
-  ] ++ lib.optionals stdenv.hostPlatform.isWasm [
-    "-DCMAKE_C_COMPILER_WORKS=ON"
-    "-DLIBCXXABI_ENABLE_THREADS=OFF"
-    "-DLIBCXXABI_ENABLE_EXCEPTIONS=OFF"
-    "-DUNIX=ON" # Required otherwise libc++ fails to detect the correct linker
-  ] ++ lib.optionals (!enableShared) [
+  ] ++ lib.optionals stdenv.hostPlatform.isWasm (
+    [
+      "-DCMAKE_C_COMPILER_WORKS=ON"
+      "-DLIBCXXABI_ENABLE_EXCEPTIONS=OFF"
+      "-DUNIX=ON" # Required otherwise libc++ fails to detect the correct linker
+    ]
+    ++ (if stdenv.cc.libc.hasThreads then [
+      "-DLIBCXXABI_ENABLE_THREADS=ON"
+      "-DLIBCXXABI_HAS_PTHREAD_API=ON"
+      "-DLIBCXXABI_HAS_EXTERNAL_THREAD_API=OFF"
+      "-DLIBCXXABI_BUILD_EXTERNAL_THREAD_LIBRARY=OFF"
+      "-DLIBCXXABI_HAS_WIN32_THREAD_API=OFF"
+    ] else [
+      "-DLIBCXXABI_ENABLE_THREADS=OFF"
+    ])
+  ) ++ lib.optionals (!enableShared) [
     "-DLIBCXXABI_ENABLE_SHARED=OFF"
   ];
 
diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index 4c49788464d4..cf4bd36e4a2c 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -2,6 +2,9 @@
 , buildPackages
 , fetchFromGitHub
 , lib
+# Enable experimental wasilibc pthread support
+, enableThreads ? false
+# For tests
 , firefox-unwrapped
 , firefox-esr-unwrapped
 }:
@@ -38,8 +41,7 @@ stdenv.mkDerivation {
       "SYSROOT_LIB:=$SYSROOT_LIB"
       "SYSROOT_INC:=$SYSROOT_INC"
       "SYSROOT_SHARE:=$SYSROOT_SHARE"
-      # https://bugzilla.mozilla.org/show_bug.cgi?id=1773200
-      "BULK_MEMORY_SOURCES:="
+      "THREAD_MODEL=${if enableThreads then "posix" else "single"}"
     )
 
   '';
@@ -53,8 +55,11 @@ stdenv.mkDerivation {
     ln -s $share/share/undefined-symbols.txt $out/lib/wasi.imports
   '';
 
-  passthru.tests = {
-    inherit firefox-unwrapped firefox-esr-unwrapped;
+  passthru = {
+    tests = {
+      inherit firefox-unwrapped firefox-esr-unwrapped;
+    };
+    hasThreads = enableThreads;
   };
 
   meta = with lib; {
