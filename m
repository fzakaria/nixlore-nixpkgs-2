From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] llvmPackages_15: make attributes buildable
Date: Sat, 07 Jan 2023 18:42:52 +0000
Message-ID: <209536.patch.c0dd5bbb2fee@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536/commits/c0dd5bbb2feeb1c9d34db0722177dc14e98dbaea
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compiler-rt/X86-support-extension.patch   | 12 +++---
 .../llvm/15/compiler-rt/armv7l.patch          | 40 ++++++++++---------
 .../darwin-targetconditionals.patch           |  9 +++--
 .../compilers/llvm/15/compiler-rt/default.nix |  2 +
 .../15/compiler-rt/gnu-install-dirs.patch     |  2 +-
 .../15/compiler-rt/iphoneos_simulator.patch   | 15 +++++++
 .../llvm/15/compiler-rt/normalize-var.patch   | 12 +++---
 pkgs/top-level/all-packages.nix               |  3 ++
 8 files changed, 60 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/15/compiler-rt/iphoneos_simulator.patch

diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/X86-support-extension.patch b/pkgs/development/compilers/llvm/15/compiler-rt/X86-support-extension.patch
index 07013e5a6825..4284d3778a4f 100644
--- a/pkgs/development/compilers/llvm/15/compiler-rt/X86-support-extension.patch
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/X86-support-extension.patch
@@ -1,8 +1,10 @@
 diff --git a/lib/builtins/CMakeLists.txt b/lib/builtins/CMakeLists.txt
-index 3a66dd9c3fb..7efc85d9f9f 100644
+index df02682..6e08768 100644
 --- a/lib/builtins/CMakeLists.txt
 +++ b/lib/builtins/CMakeLists.txt
-@@ -348,4 +348,8 @@ if (NOT MSVC)
+@@ -353,6 +353,10 @@ if (NOT MSVC)
+     )
+   endif()
  
 +  set(i486_SOURCES ${i386_SOURCES})
 +  set(i586_SOURCES ${i386_SOURCES})
@@ -11,11 +13,11 @@ index 3a66dd9c3fb..7efc85d9f9f 100644
    if (WIN32)
      set(i386_SOURCES
        ${i386_SOURCES}
-@@ -723,6 +723,7 @@ else ()
-   endif()
+@@ -731,6 +735,7 @@ else ()
+   append_list_if(COMPILER_RT_HAS_ASM_LSE HAS_ASM_LSE BUILTIN_DEFS)
  
    foreach (arch ${BUILTIN_SUPPORTED_ARCH})
 +      message("arch: ${arch}")
      if (CAN_TARGET_${arch})
+       set(BUILTIN_CFLAGS_${arch} ${BUILTIN_CFLAGS})
        # For ARM archs, exclude any VFP builtins if VFP is not supported
-       if (${arch} MATCHES "^(arm|armhf|armv7|armv7s|armv7k|armv7m|armv7em)$")
diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/armv7l.patch b/pkgs/development/compilers/llvm/15/compiler-rt/armv7l.patch
index 120cfe6feb2a..108964f59663 100644
--- a/pkgs/development/compilers/llvm/15/compiler-rt/armv7l.patch
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/armv7l.patch
@@ -1,32 +1,34 @@
-diff -ur compiler-rt-10.0.0.src/cmake/builtin-config-ix.cmake compiler-rt-10.0.0.src-patched/cmake/builtin-config-ix.cmake
---- compiler-rt-10.0.0.src/cmake/builtin-config-ix.cmake	2020-03-24 00:01:02.000000000 +0900
-+++ compiler-rt-10.0.0.src-patched/cmake/builtin-config-ix.cmake	2020-05-10 03:42:00.883450706 +0900
-@@ -24,7 +24,7 @@
- 
+diff --git a/cmake/builtin-config-ix.cmake b/cmake/builtin-config-ix.cmake
+index 0dce39a..80f31f0 100644
+--- a/cmake/builtin-config-ix.cmake
++++ b/cmake/builtin-config-ix.cmake
+@@ -45,7 +45,7 @@ asm(\"cas w0, w1, [x2]\");
+ ")
  
  set(ARM64 aarch64)
--set(ARM32 arm armhf armv6m armv7m armv7em armv7 armv7s armv7k)
-+set(ARM32 arm armhf armv6m armv7m armv7em armv7 armv7s armv7k armv7l)
+-set(ARM32 arm armhf armv6m armv7m armv7em armv7 armv7s armv7k armv8m.main armv8.1m.main)
++set(ARM32 arm armhf armv6m armv7m armv7em armv7 armv7s armv7k armv7l armv8m.main armv8.1m.main)
+ set(AVR avr)
  set(HEXAGON hexagon)
  set(X86 i386)
- set(X86_64 x86_64)
-diff -ur compiler-rt-10.0.0.src/lib/builtins/CMakeLists.txt compiler-rt-10.0.0.src-patched/lib/builtins/CMakeLists.txt
---- compiler-rt-10.0.0.src/lib/builtins/CMakeLists.txt	2020-03-24 00:01:02.000000000 +0900
-+++ compiler-rt-10.0.0.src-patched/lib/builtins/CMakeLists.txt	2020-05-10 03:44:49.468579650 +0900
-@@ -474,6 +474,7 @@
+diff --git a/lib/builtins/CMakeLists.txt b/lib/builtins/CMakeLists.txt
+index 6e08768..72c12af 100644
+--- a/lib/builtins/CMakeLists.txt
++++ b/lib/builtins/CMakeLists.txt
+@@ -569,6 +569,7 @@ set(armhf_SOURCES ${arm_SOURCES})
  set(armv7_SOURCES ${arm_SOURCES})
  set(armv7s_SOURCES ${arm_SOURCES})
  set(armv7k_SOURCES ${arm_SOURCES})
 +set(armv7l_SOURCES ${arm_SOURCES})
  set(arm64_SOURCES ${aarch64_SOURCES})
- 
- # macho_embedded archs
-@@ -595,7 +596,7 @@
-   foreach (arch ${BUILTIN_SUPPORTED_ARCH})
+ set(arm64e_SOURCES ${aarch64_SOURCES})
+ set(arm64_32_SOURCES ${aarch64_SOURCES})
+@@ -739,7 +740,7 @@ else ()
      if (CAN_TARGET_${arch})
+       set(BUILTIN_CFLAGS_${arch} ${BUILTIN_CFLAGS})
        # For ARM archs, exclude any VFP builtins if VFP is not supported
--      if (${arch} MATCHES "^(arm|armhf|armv7|armv7s|armv7k|armv7m|armv7em)$")
-+      if (${arch} MATCHES "^(arm|armhf|armv7|armv7s|armv7k|armv7l|armv7m|armv7em)$")
+-      if (${arch} MATCHES "^(arm|armhf|armv7|armv7s|armv7k|armv7m|armv7em|armv8m.main|armv8.1m.main)$")
++      if (${arch} MATCHES "^(arm|armhf|armv7|armv7s|armv7k|armv7l|armv7m|armv7em|armv8m.main|armv8.1m.main)$")
          string(REPLACE ";" " " _TARGET_${arch}_CFLAGS "${TARGET_${arch}_CFLAGS}")
-         check_compile_definition(__VFP_FP__ "${CMAKE_C_FLAGS} ${_TARGET_${arch}_CFLAGS}" COMPILER_RT_HAS_${arch}_VFP)
+         check_compile_definition(__ARM_FP "${CMAKE_C_FLAGS} ${_TARGET_${arch}_CFLAGS}" COMPILER_RT_HAS_${arch}_VFP)
          if(NOT COMPILER_RT_HAS_${arch}_VFP)
diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/darwin-targetconditionals.patch b/pkgs/development/compilers/llvm/15/compiler-rt/darwin-targetconditionals.patch
index 425dc2af01e7..90106d601fae 100644
--- a/pkgs/development/compilers/llvm/15/compiler-rt/darwin-targetconditionals.patch
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/darwin-targetconditionals.patch
@@ -1,7 +1,8 @@
 diff --git a/lib/sanitizer_common/sanitizer_mac.cpp b/lib/sanitizer_common/sanitizer_mac.cpp
+index 1ae69e1..6b59c80 100644
 --- a/lib/sanitizer_common/sanitizer_mac.cpp
 +++ b/lib/sanitizer_common/sanitizer_mac.cpp
-@@ -613,9 +613,15 @@ HandleSignalMode GetHandleSignalMode(int signum) {
+@@ -628,9 +628,15 @@ HandleSignalMode GetHandleSignalMode(int signum) {
  // Offset example:
  // XNU 17 -- macOS 10.13 -- iOS 11 -- tvOS 11 -- watchOS 4
  constexpr u16 GetOSMajorKernelOffset() {
@@ -20,7 +21,7 @@ diff --git a/lib/sanitizer_common/sanitizer_mac.cpp b/lib/sanitizer_common/sanit
  }
  
  using VersStr = char[64];
-@@ -627,13 +633,13 @@ static uptr ApproximateOSVersionViaKernelVersion(VersStr vers) {
+@@ -642,13 +648,13 @@ static uptr ApproximateOSVersionViaKernelVersion(VersStr vers) {
    u16 os_major = kernel_major - offset;
  
    const char *format = "%d.0";
@@ -40,7 +41,7 @@ diff --git a/lib/sanitizer_common/sanitizer_mac.cpp b/lib/sanitizer_common/sanit
    return internal_snprintf(vers, sizeof(VersStr), format, os_major);
  }
  
-@@ -681,15 +687,14 @@ void ParseVersion(const char *vers, u16 *major, u16 *minor) {
+@@ -696,15 +702,14 @@ void ParseVersion(const char *vers, u16 *major, u16 *minor) {
  // Aligned versions example:
  // macOS 10.15 -- iOS 13 -- tvOS 13 -- watchOS 6
  static void MapToMacos(u16 *major, u16 *minor) {
@@ -61,7 +62,7 @@ diff --git a/lib/sanitizer_common/sanitizer_mac.cpp b/lib/sanitizer_common/sanit
  
    if (*major >= 16) {  // macOS 11+
      *major -= 5;
-@@ -697,6 +702,7 @@ static void MapToMacos(u16 *major, u16 *minor) {
+@@ -712,6 +717,7 @@ static void MapToMacos(u16 *major, u16 *minor) {
      *minor = *major;
      *major = 10;
    }
diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
index ae4a7f1244ef..6dd8c3e7250a 100644
--- a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation {
     ./darwin-targetconditionals.patch
     ../../common/compiler-rt/darwin-plistbuddy-workaround.patch
     ./armv7l.patch
+    # it fail if it doesn't detect simulator sdk
+    ./iphoneos_simulator.patch
   ];
 
   # TSAN requires XPC on Darwin, which we have no public/free source files for. We can depend on the Apple frameworks
diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/15/compiler-rt/gnu-install-dirs.patch
index f3b1f63a7d71..c768e819da03 100644
--- a/pkgs/development/compilers/llvm/15/compiler-rt/gnu-install-dirs.patch
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/gnu-install-dirs.patch
@@ -1,5 +1,5 @@
 diff --git a/cmake/base-config-ix.cmake b/cmake/base-config-ix.cmake
-index 8a6219568b3f..30ee68a47ccf 100644
+index 8a62195..30ee68a 100644
 --- a/cmake/base-config-ix.cmake
 +++ b/cmake/base-config-ix.cmake
 @@ -100,13 +100,13 @@ endif()
diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/iphoneos_simulator.patch b/pkgs/development/compilers/llvm/15/compiler-rt/iphoneos_simulator.patch
new file mode 100644
index 000000000000..111860cf2db7
--- /dev/null
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/iphoneos_simulator.patch
@@ -0,0 +1,15 @@
+diff --git a/cmake/builtin-config-ix.cmake b/cmake/builtin-config-ix.cmake
+index 56f46f3..656ad79 100644
+--- a/cmake/builtin-config-ix.cmake
++++ b/cmake/builtin-config-ix.cmake
+@@ -118,10 +118,6 @@ if(APPLE)
+       ${DARWIN_ios_MIN_VER_FLAG}=${DARWIN_ios_BUILTIN_MIN_VER})
+     set(DARWIN_ios_BUILTIN_ALL_POSSIBLE_ARCHS ${ARM64} ${ARM32})
+     set(DARWIN_iossim_BUILTIN_ALL_POSSIBLE_ARCHS ${X86} ${X86_64})
+-    find_darwin_sdk_version(iossim_sdk_version "iphonesimulator")
+-    if ("${iossim_sdk_version}" VERSION_GREATER 14.0 OR "${iossim_sdk_version}" VERSION_EQUAL 14.0)
+-      list(APPEND DARWIN_iossim_BUILTIN_ALL_POSSIBLE_ARCHS arm64)
+-    endif()
+   endif()
+   if(COMPILER_RT_ENABLE_WATCHOS)
+     list(APPEND DARWIN_EMBEDDED_PLATFORMS watchos)
diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/normalize-var.patch b/pkgs/development/compilers/llvm/15/compiler-rt/normalize-var.patch
index 135cf625ef78..f531b6c3a552 100644
--- a/pkgs/development/compilers/llvm/15/compiler-rt/normalize-var.patch
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/normalize-var.patch
@@ -1,10 +1,10 @@
-diff --git a/compiler-rt/cmake/Modules/CompilerRTUtils.cmake b/compiler-rt/cmake/Modules/CompilerRTUtils.cmake
-index f1f46fb9599c..6f19e69507ba 100644
+diff --git a/cmake/Modules/CompilerRTUtils.cmake b/cmake/Modules/CompilerRTUtils.cmake
+index e322af8..4d93292 100644
 --- a/cmake/Modules/CompilerRTUtils.cmake
 +++ b/cmake/Modules/CompilerRTUtils.cmake
-@@ -302,8 +302,9 @@ macro(load_llvm_config)
-     # Get some LLVM variables from LLVMConfig.
-     include("${LLVM_CMAKE_PATH}/LLVMConfig.cmake")
+@@ -392,8 +392,9 @@ macro(load_llvm_config)
+     endif()
+     unset(LLVM_CMAKE_INCLUDE_FILE)
  
 -    set(LLVM_LIBRARY_OUTPUT_INTDIR
 -      ${LLVM_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX})
@@ -12,5 +12,5 @@ index f1f46fb9599c..6f19e69507ba 100644
 +      ${LLVM_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX}
 +      REALPATH)
    endif()
- endmacro()
  
+   # Finally set the cache variable now that `llvm-config` has also had a chance
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7491bc8e75ac..066945a340e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15142,6 +15142,9 @@ with pkgs;
     inherit (stdenvAdapters) overrideCC;
     buildLlvmTools = buildPackages.llvmPackages_15.tools;
     targetLlvmLibraries = targetPackages.llvmPackages_15.libraries or llvmPackages_15.libraries;
+    # Clang 12 is required because it support __attribute__((using_if_exists))
+    # https://github.com/llvm/llvm-project/blob/llvmorg-14.0.6/libcxx/include/__config#L423-L424
+    stdenv = if stdenv.isDarwin then llvmPackages_13.stdenv else stdenv;
   }));
 
   llvmPackages_latest = llvmPackages_14;
