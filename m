From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] swiftpm: factor out cmake glue installation
Date: Tue, 06 Sep 2022 08:32:43 +0000
Message-ID: <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977/commits/aae355626f804d662d1cc81e8880513ebb008e60
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/swiftpm/cmake-glue.nix    | 90 +++++++++++++++++++
 .../cmake-glue/ArgumentParserConfig.cmake     |  5 --
 .../swiftpm/cmake-glue/LLBuildConfig.cmake    |  5 --
 .../cmake-glue/SwiftCollectionsConfig.cmake   |  8 --
 .../cmake-glue/SwiftCryptoConfig.cmake        |  2 -
 .../cmake-glue/SwiftDriverConfig.cmake        |  8 --
 .../cmake-glue/SwiftSystemConfig.cmake        |  2 -
 .../swift/swiftpm/cmake-glue/TSCConfig.cmake  |  8 --
 .../swift/swiftpm/cmake-glue/YamsConfig.cmake |  5 --
 .../compilers/swift/swiftpm/default.nix       | 63 ++-----------
 10 files changed, 99 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue.nix
 delete mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue/ArgumentParserConfig.cmake
 delete mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue/LLBuildConfig.cmake
 delete mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftCollectionsConfig.cmake
 delete mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftCryptoConfig.cmake
 delete mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftDriverConfig.cmake
 delete mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftSystemConfig.cmake
 delete mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue/TSCConfig.cmake
 delete mode 100644 pkgs/development/compilers/swift/swiftpm/cmake-glue/YamsConfig.cmake

diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue.nix b/pkgs/development/compilers/swift/swiftpm/cmake-glue.nix
new file mode 100644
index 000000000000..f297eafd389b
--- /dev/null
+++ b/pkgs/development/compilers/swift/swiftpm/cmake-glue.nix
@@ -0,0 +1,90 @@
+# SwiftPM dependencies are normally not installed using CMake, and only provide
+# CMake modules to link them together in a build tree. We have separate
+# derivations, so need a real install step. Here we provide our own minimal
+# CMake modules to install along with the build products.
+{ lib, stdenv, swift }:
+let
+
+  inherit (stdenv.hostPlatform) extensions;
+
+  # This file exports shell snippets for use in postInstall.
+  mkInstallScript = module: template: ''
+    mkdir -p $out/lib/cmake/${module}
+    (
+      export staticLibExt="${extensions.staticLibrary}"
+      export sharedLibExt="${extensions.sharedLibrary}"
+      export swiftOs="${swift.swiftOs}"
+      substituteAll \
+        ${builtins.toFile "${module}Config.cmake" template} \
+        $out/lib/cmake/${module}/${module}Config.cmake
+    )
+  '';
+
+in lib.mapAttrs mkInstallScript {
+  SwiftSystem = ''
+    add_library(SwiftSystem::SystemPackage STATIC IMPORTED)
+    set_property(TARGET SwiftSystem::SystemPackage PROPERTY IMPORTED_LOCATION "@out@/lib/swift_static/@swiftOs@/libSystemPackage@staticLibExt@")
+  '';
+
+  SwiftCollections = ''
+    add_library(SwiftCollections::Collections STATIC IMPORTED)
+    set_property(TARGET SwiftCollections::Collections PROPERTY IMPORTED_LOCATION "@out@/lib/swift_static/@swiftOs@/libCollections@staticLibExt@")
+
+    add_library(SwiftCollections::DequeModule STATIC IMPORTED)
+    set_property(TARGET SwiftCollections::DequeModule PROPERTY IMPORTED_LOCATION "@out@/lib/swift_static/@swiftOs@/libDequeModule@staticLibExt@")
+
+    add_library(SwiftCollections::OrderedCollections STATIC IMPORTED)
+    set_property(TARGET SwiftCollections::OrderedCollections PROPERTY IMPORTED_LOCATION "@out@/lib/swift_static/@swiftOs@/libOrderedCollections@staticLibExt@")
+  '';
+
+  TSC = ''
+    add_library(TSCLibc SHARED IMPORTED)
+    set_property(TARGET TSCLibc PROPERTY IMPORTED_LOCATION "@out@/lib/libTSCLibc@sharedLibExt@")
+
+    add_library(TSCBasic SHARED IMPORTED)
+    set_property(TARGET TSCBasic PROPERTY IMPORTED_LOCATION "@out@/lib/libTSCBasic@sharedLibExt@")
+
+    add_library(TSCUtility SHARED IMPORTED)
+    set_property(TARGET TSCUtility PROPERTY IMPORTED_LOCATION "@out@/lib/libTSCUtility@sharedLibExt@")
+  '';
+
+  ArgumentParser = ''
+    add_library(ArgumentParser SHARED IMPORTED)
+    set_property(TARGET ArgumentParser PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libArgumentParser@sharedLibExt@")
+
+    add_library(ArgumentParserToolInfo SHARED IMPORTED)
+    set_property(TARGET ArgumentParserToolInfo PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libArgumentParserToolInfo@sharedLibExt@")
+  '';
+
+  Yams = ''
+    add_library(CYaml SHARED IMPORTED)
+    set_property(TARGET CYaml PROPERTY IMPORTED_LOCATION "@out@/lib/libCYaml@sharedLibExt@")
+
+    add_library(Yams SHARED IMPORTED)
+    set_property(TARGET Yams PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libYams@sharedLibExt@")
+  '';
+
+  LLBuild = ''
+    add_library(libllbuild SHARED IMPORTED)
+    set_property(TARGET libllbuild PROPERTY IMPORTED_LOCATION "@out@/lib/libllbuild@sharedLibExt@")
+
+    add_library(llbuildSwift SHARED IMPORTED)
+    set_property(TARGET llbuildSwift PROPERTY IMPORTED_LOCATION "@out@/lib/swift/pm/llbuild/libllbuildSwift@sharedLibExt@")
+  '';
+
+  SwiftDriver = ''
+    add_library(SwiftDriver SHARED IMPORTED)
+    set_property(TARGET SwiftDriver PROPERTY IMPORTED_LOCATION "@out@/lib/libSwiftDriver@sharedLibExt@")
+
+    add_library(SwiftDriverExecution SHARED IMPORTED)
+    set_property(TARGET SwiftDriverExecution PROPERTY IMPORTED_LOCATION "@out@/lib/libSwiftDriverExecution@sharedLibExt@")
+
+    add_library(SwiftOptions SHARED IMPORTED)
+    set_property(TARGET SwiftOptions PROPERTY IMPORTED_LOCATION "@out@/lib/libSwiftOptions@sharedLibExt@")
+  '';
+
+  SwiftCrypto = ''
+    add_library(Crypto SHARED IMPORTED)
+    set_property(TARGET Crypto PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libCrypto@sharedLibExt@")
+  '';
+}
diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue/ArgumentParserConfig.cmake b/pkgs/development/compilers/swift/swiftpm/cmake-glue/ArgumentParserConfig.cmake
deleted file mode 100644
index 201cbb3048bb..000000000000
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue/ArgumentParserConfig.cmake
+++ /dev/null
@@ -1,5 +0,0 @@
-add_library(ArgumentParser SHARED IMPORTED)
-set_property(TARGET ArgumentParser PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libArgumentParser@dylibExt@")
-
-add_library(ArgumentParserToolInfo SHARED IMPORTED)
-set_property(TARGET ArgumentParserToolInfo PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libArgumentParserToolInfo@dylibExt@")
diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue/LLBuildConfig.cmake b/pkgs/development/compilers/swift/swiftpm/cmake-glue/LLBuildConfig.cmake
deleted file mode 100644
index d240bcb3429d..000000000000
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue/LLBuildConfig.cmake
+++ /dev/null
@@ -1,5 +0,0 @@
-add_library(libllbuild SHARED IMPORTED)
-set_property(TARGET libllbuild PROPERTY IMPORTED_LOCATION "@out@/lib/libllbuild@dylibExt@")
-
-add_library(llbuildSwift SHARED IMPORTED)
-set_property(TARGET llbuildSwift PROPERTY IMPORTED_LOCATION "@out@/lib/swift/pm/llbuild/libllbuildSwift@dylibExt@")
diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftCollectionsConfig.cmake b/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftCollectionsConfig.cmake
deleted file mode 100644
index e26bdaca7e73..000000000000
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftCollectionsConfig.cmake
+++ /dev/null
@@ -1,8 +0,0 @@
-add_library(SwiftCollections::Collections STATIC IMPORTED)
-set_property(TARGET SwiftCollections::Collections PROPERTY IMPORTED_LOCATION "@out@/lib/swift_static/@swiftOs@/libCollections@staticLibExt@")
-
-add_library(SwiftCollections::DequeModule STATIC IMPORTED)
-set_property(TARGET SwiftCollections::DequeModule PROPERTY IMPORTED_LOCATION "@out@/lib/swift_static/@swiftOs@/libDequeModule@staticLibExt@")
-
-add_library(SwiftCollections::OrderedCollections STATIC IMPORTED)
-set_property(TARGET SwiftCollections::OrderedCollections PROPERTY IMPORTED_LOCATION "@out@/lib/swift_static/@swiftOs@/libOrderedCollections@staticLibExt@")
diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftCryptoConfig.cmake b/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftCryptoConfig.cmake
deleted file mode 100644
index 89644f62f9ff..000000000000
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftCryptoConfig.cmake
+++ /dev/null
@@ -1,2 +0,0 @@
-add_library(Crypto SHARED IMPORTED)
-set_property(TARGET Crypto PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libCrypto@dylibExt@")
diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftDriverConfig.cmake b/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftDriverConfig.cmake
deleted file mode 100644
index 5439714c480f..000000000000
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftDriverConfig.cmake
+++ /dev/null
@@ -1,8 +0,0 @@
-add_library(SwiftDriver SHARED IMPORTED)
-set_property(TARGET SwiftDriver PROPERTY IMPORTED_LOCATION "@out@/lib/libSwiftDriver@dylibExt@")
-
-add_library(SwiftDriverExecution SHARED IMPORTED)
-set_property(TARGET SwiftDriverExecution PROPERTY IMPORTED_LOCATION "@out@/lib/libSwiftDriverExecution@dylibExt@")
-
-add_library(SwiftOptions SHARED IMPORTED)
-set_property(TARGET SwiftOptions PROPERTY IMPORTED_LOCATION "@out@/lib/libSwiftOptions@dylibExt@")
diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftSystemConfig.cmake b/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftSystemConfig.cmake
deleted file mode 100644
index af48f34e71b8..000000000000
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue/SwiftSystemConfig.cmake
+++ /dev/null
@@ -1,2 +0,0 @@
-add_library(SwiftSystem::SystemPackage STATIC IMPORTED)
-set_property(TARGET SwiftSystem::SystemPackage PROPERTY IMPORTED_LOCATION "@out@/lib/swift_static/@swiftOs@/libSystemPackage@staticLibExt@")
diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue/TSCConfig.cmake b/pkgs/development/compilers/swift/swiftpm/cmake-glue/TSCConfig.cmake
deleted file mode 100644
index 76c5e6ccd072..000000000000
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue/TSCConfig.cmake
+++ /dev/null
@@ -1,8 +0,0 @@
-add_library(TSCLibc SHARED IMPORTED)
-set_property(TARGET TSCLibc PROPERTY IMPORTED_LOCATION "@out@/lib/libTSCLibc@dylibExt@")
-
-add_library(TSCBasic SHARED IMPORTED)
-set_property(TARGET TSCBasic PROPERTY IMPORTED_LOCATION "@out@/lib/libTSCBasic@dylibExt@")
-
-add_library(TSCUtility SHARED IMPORTED)
-set_property(TARGET TSCUtility PROPERTY IMPORTED_LOCATION "@out@/lib/libTSCUtility@dylibExt@")
diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue/YamsConfig.cmake b/pkgs/development/compilers/swift/swiftpm/cmake-glue/YamsConfig.cmake
deleted file mode 100644
index 7f586698bd4a..000000000000
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue/YamsConfig.cmake
+++ /dev/null
@@ -1,5 +0,0 @@
-add_library(CYaml SHARED IMPORTED)
-set_property(TARGET CYaml PROPERTY IMPORTED_LOCATION "@out@/lib/libCYaml@dylibExt@")
-
-add_library(Yams SHARED IMPORTED)
-set_property(TARGET Yams PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libYams@dylibExt@")
diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
index b321daa3a8c4..67198a3c2584 100644
--- a/pkgs/development/compilers/swift/swiftpm/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/default.nix
@@ -27,6 +27,7 @@ let
 
   sources = callPackage ../sources.nix { };
   generated = swiftpm2nix.helpers ./generated;
+  cmakeGlue = callPackage ./cmake-glue.nix { };
 
   # Common attributes for the bootstrap swiftpm and the final swiftpm.
   commonAttrs = {
@@ -146,13 +147,7 @@ let
     name = "swift-system";
     src = generated.sources.swift-system;
 
-    postInstall = ''
-      # Provide a CMake module.
-      mkdir -p $out/lib/cmake/SwiftSystem
-      export staticLibExt="${stdenv.hostPlatform.extensions.staticLibrary}"
-      export swiftOs="${swiftOs}"
-      substituteAll ${./cmake-glue/SwiftSystemConfig.cmake} $out/lib/cmake/SwiftSystem/SwiftSystemConfig.cmake
-    ''
+    postInstall = cmakeGlue.SwiftSystem
       + lib.optionalString (!stdenv.isDarwin) ''
         # The cmake rules apparently only use the Darwin install convention.
         # Fix up the installation so the module can be found on non-Darwin.
@@ -172,13 +167,7 @@ let
       sed -i -e '/BUILD_SHARED_LIBS/d' CMakeLists.txt
     '';
 
-    postInstall = ''
-      # Provide a CMake module.
-      mkdir -p $out/lib/cmake/SwiftCollections
-      export staticLibExt="${stdenv.hostPlatform.extensions.staticLibrary}"
-      export swiftOs="${swiftOs}"
-      substituteAll ${./cmake-glue/SwiftCollectionsConfig.cmake} $out/lib/cmake/SwiftCollections/SwiftCollectionsConfig.cmake
-    ''
+    postInstall = cmakeGlue.SwiftCollections
       + lib.optionalString (!stdenv.isDarwin) ''
         # The cmake rules apparently only use the Darwin install convention.
         # Fix up the installation so the module can be found on non-Darwin.
@@ -196,7 +185,7 @@ let
       sqlite
     ];
 
-    postInstall = ''
+    postInstall = cmakeGlue.TSC + ''
       # Swift modules are not installed.
       mkdir -p $out/${swiftModuleSubdir}
       cp swift/*.swift{module,doc} $out/${swiftModuleSubdir}/
@@ -207,11 +196,6 @@ let
       # Headers are not installed.
       mkdir -p $out/include
       cp -r ../Sources/TSCclibc/include $out/include/TSC
-
-      # Provide a CMake module.
-      mkdir -p $out/lib/cmake/TSC
-      export dylibExt="${stdenv.hostPlatform.extensions.sharedLibrary}"
-      substituteAll ${./cmake-glue/TSCConfig.cmake} $out/lib/cmake/TSC/TSCConfig.cmake
     '';
   };
 
@@ -226,13 +210,7 @@ let
       "-DBUILD_EXAMPLES=NO"
     ];
 
-    postInstall = ''
-      # Provide a CMake module.
-      mkdir -p $out/lib/cmake/ArgumentParser
-      export dylibExt="${stdenv.hostPlatform.extensions.sharedLibrary}"
-      export swiftOs="${swiftOs}"
-      substituteAll ${./cmake-glue/ArgumentParserConfig.cmake} $out/lib/cmake/ArgumentParser/ArgumentParserConfig.cmake
-    ''
+    postInstall = cmakeGlue.ArgumentParser
       + lib.optionalString stdenv.isLinux ''
         # Fix rpath so ArgumentParserToolInfo can be found.
         patchelf --add-rpath "$out/lib/swift/${swiftOs}" \
@@ -247,13 +225,7 @@ let
     # Conflicts with BUILD file on case-insensitive filesystems.
     cmakeBuildDir = "_build";
 
-    postInstall = ''
-      # Provide a CMake module.
-      mkdir -p $out/lib/cmake/Yams
-      export dylibExt="${stdenv.hostPlatform.extensions.sharedLibrary}"
-      export swiftOs="${swiftOs}"
-      substituteAll ${./cmake-glue/YamsConfig.cmake} $out/lib/cmake/Yams/YamsConfig.cmake
-    '';
+    postInstall = cmakeGlue.Yams;
   };
 
   llbuild = mkBootstrapDerivation {
@@ -287,18 +259,13 @@ let
       "-DLLBUILD_SUPPORT_BINDINGS=Swift"
     ];
 
-    postInstall = ''
+    postInstall = cmakeGlue.LLBuild + ''
       # Install module map.
       cp ../products/libllbuild/include/module.modulemap $out/include
 
       # Swift modules are not installed.
       mkdir -p $out/${swiftModuleSubdir}
       cp products/llbuildSwift/*.swift{module,doc} $out/${swiftModuleSubdir}/
-
-      # Provide a CMake module.
-      mkdir -p $out/lib/cmake/LLBuild
-      export dylibExt="${stdenv.hostPlatform.extensions.sharedLibrary}"
-      substituteAll ${./cmake-glue/LLBuildConfig.cmake} $out/lib/cmake/LLBuild/LLBuildConfig.cmake
     '';
   };
 
@@ -314,16 +281,10 @@ let
       swift-tools-support-core
     ];
 
-    postInstall = ''
+    postInstall = cmakeGlue.SwiftDriver + ''
       # Swift modules are not installed.
       mkdir -p $out/${swiftModuleSubdir}
       cp swift/*.swift{module,doc} $out/${swiftModuleSubdir}/
-
-      # Provide a CMake module.
-      mkdir -p $out/lib/cmake/SwiftDriver
-      export dylibExt="${stdenv.hostPlatform.extensions.sharedLibrary}"
-      export swiftOs="${swiftOs}"
-      substituteAll ${./cmake-glue/SwiftDriverConfig.cmake} $out/lib/cmake/SwiftDriver/SwiftDriverConfig.cmake
     '';
   };
 
@@ -336,18 +297,12 @@ let
         --replace /usr/bin/ar $NIX_CC/bin/ar
     '';
 
-    postInstall = ''
+    postInstall = cmakeGlue.SwiftCrypto + ''
       # Static libs are not installed.
       cp lib/*.a $out/lib/
 
       # Headers are not installed.
       cp -r ../Sources/CCryptoBoringSSL/include $out/include
-
-      # Provide a CMake module.
-      mkdir -p $out/lib/cmake/SwiftCrypto
-      export dylibExt="${stdenv.hostPlatform.extensions.sharedLibrary}"
-      export swiftOs="${swiftOs}"
-      substituteAll ${./cmake-glue/SwiftCryptoConfig.cmake} $out/lib/cmake/SwiftCrypto/SwiftCryptoConfig.cmake
     '';
   };
 
