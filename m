From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin.CoreFoundation: update to swift newest version 5.3.2
Date: Thu, 21 Jan 2021 15:46:17 +0000
Message-ID: <110357.patch.128adaa3e233@nixpkgs.nixlore.dev>
In-Reply-To: <110357@nixpkgs.nixlore.dev>
References: <110357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110357/commits/128adaa3e233abcfb1e2803f74c698e1c7863897
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift-corelibs/foundation/default.nix     | 89 +++++++++++--------
 pkgs/stdenv/darwin/default.nix                |  1 -
 pkgs/top-level/darwin-packages.nix            |  2 +-
 3 files changed, 51 insertions(+), 41 deletions(-)

diff --git a/pkgs/os-specific/darwin/swift-corelibs/foundation/default.nix b/pkgs/os-specific/darwin/swift-corelibs/foundation/default.nix
index 85e66d0e7463..9914b9c07ad8 100644
--- a/pkgs/os-specific/darwin/swift-corelibs/foundation/default.nix
+++ b/pkgs/os-specific/darwin/swift-corelibs/foundation/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, fetchurl, ninja, python3, curl, libxml2, objc4, ICU }:
+{ lib, stdenv, fetchFromGitHub, fetchurl, fetchpatch, ninja, cmake, curl, libxml2, ICU }:
 
 let
   # 10.12 adds a new sysdir.h that our version of CoreFoundation in the main derivation depends on, but
@@ -10,71 +10,74 @@ let
   };
 in
 
-stdenv.mkDerivation {
-  name = "swift-corefoundation";
+stdenv.mkDerivation rec {
+  pname   = "CoreFoundation";
+  version = "swift-5.3.2"; # not the real version, APPLE refuse to give one. https://github.com/apple/swift-corelibs-foundation/commit/df3ec55fe6c162d590a7653d89ad669c2b9716b1#commitcomment-30442619
 
   src = fetchFromGitHub {
     owner  = "apple";
     repo   = "swift-corelibs-foundation";
-    rev    = "71aaba20e1450a82c516af1342fe23268e15de0a";
-    sha256 = "17kpql0f27xxz4jjw84vpas5f5sn4vdqwv10g151rc3rswbwln1z";
+    rev    = "${version}-RELEASE";
+    sha256 = "1fd0djza84rdh4jw7kw0kgm22r7jmga6zx1drzpymvpqyscxqsdq";
   };
 
-  nativeBuildInputs = [ ninja python3 ];
-  buildInputs = [ curl libxml2 objc4 ICU ];
+  # TODO: patches are in upstream. Check if they can be dropped in next update.
+  patches = [
+    # fix unwanted including objc
+    (fetchpatch {
+      url = "https://github.com/apple/swift-corelibs-foundation/pull/2976/commits/1e92742e04cb73a7d1572245be3a5c31cbe81e14.patch";
+      sha256 = "0hqg8jikdfqzx52lnz3y17cd0rxby1jik78dgfggv3lqx4hfh3dz";
+    })
+    # fix extra symbol __kCFAllocatorTypeID_CONST
+    (fetchpatch {
+      url = "https://github.com/apple/swift-corelibs-foundation/commit/5a022ef99f37f78eb2f758fa47e2d751469151f9.patch";
+      sha256 = "1wyaxzdnzf11p8h28nx426ri8m179pmgz3ljp9y97sc3xajw1rla";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ninja ];
+  buildInputs = [ curl libxml2 ICU ];
 
   sourceRoot = "source/CoreFoundation";
+  patchFlags = "-p2";
 
-  patchPhase = ''
+  postPatch = ''
     cp ${sysdir-free-system-directories} Base.subproj/CFSystemDirectories.c
 
-    # In order, since I can't comment individual lines:
-    # 1. Disable dispatch support for now
-    # 2. For the linker too
-    # 3. Use the legit CoreFoundation.h, not the one telling you not to use it because of Swift
-    substituteInPlace build.py \
-      --replace "cf.CFLAGS += '-DDEPLOYMENT" '#' \
-      --replace "cf.LDFLAGS += '-ldispatch" '#'
-
-    # Fix sandbox impurities.
-    substituteInPlace ../lib/script.py \
-      --replace '/bin/cp' cp
-
     # Includes xpc for some initialization routine that they don't define anyway, so no harm here
     substituteInPlace PlugIn.subproj/CFBundlePriv.h \
-      --replace '#if (TARGET_OS_MAC' '#if (0'
-
-    # Why do we define __GNU__? Is that normal?
-    substituteInPlace Base.subproj/CFAsmMacros.h \
-      --replace '#if defined(__GNU__) ||' '#if 0 &&'
-
-    # The MIN macro doesn't seem to be defined sensibly for us. Not sure if our stdenv or their bug
-    substituteInPlace Base.subproj/CoreFoundation_Prefix.h \
-      --replace '#if DEPLOYMENT_TARGET_WINDOWS || DEPLOYMENT_TARGET_LINUX' '#if 1'
+      --replace '#if TARGET_OS_OSX || TARGET_OS_IPHONE' '#if 0'
 
     # Somehow our ICU doesn't have this, probably because it's too old (we'll update it soon when we update the rest of the SDK)
     substituteInPlace Locale.subproj/CFLocale.c \
       --replace '#if U_ICU_VERSION_MAJOR_NUM' '#if 0 //'
   '';
 
-  BUILD_DIR = "./Build";
-  CFLAGS = "-DINCLUDE_OBJC -I${libxml2.dev}/include/libxml2"; # They seem to assume we include objc in some places and not in others, make a PR; also not sure why but libxml2 include path isn't getting picked up from buildInputs
+  # DSTROOT   = "$out";
+  # PREFIX    = "";
+  # BUILD_DIR = "./Build";
 
-  # I'm guessing at the version here. https://github.com/apple/swift-corelibs-foundation/commit/df3ec55fe6c162d590a7653d89ad669c2b9716b1 imported "high sierra"
-  # and this version is a version from there. No idea how accurate it is.
-  LDFLAGS = "-current_version 1454.90.0 -compatibility_version 150.0.0 -init ___CFInitialize";
+  CFLAGS = [
+    # these are defined in ForSwiftFoundationOnly.h but used outside Swift. https://bugs.swift.org/browse/SR-14077
+    "-D_CFAllocatorHintZeroWhenAllocating=1"
+    "-D_CFThreadRef=pthread_t"
+    "-D_CFThreadSpecificKey=pthread_key_t"
 
-  configurePhase = ''
-    ../configure release --sysroot UNUSED
-  '';
+    # A required string but never defined, not even in Apple's build script. https://bugs.swift.org/browse/SR-14078
+    ''-DOS_LOG_SUBSYSTEM_RUNTIME_ISSUES=\"os_log_subsystem_runtime_issues\"''
+  ];
+
+  # See comment beside ${version}. No idea how accurate it is.
+  # LDFLAGS = "-current_version 1454.90.0 -compatibility_version 150.0.0 -init ___CFInitialize";
 
-  enableParallelBuilding = true;
+  enableParallelBuilding = false;
 
+  # FIXME: It seems fixed. Trun true if not, otherwise delete below next update.
   # FIXME: Workaround for intermittent build failures of CFRuntime.c.
   # Based on testing this issue seems to only occur with clang_7, so
   # please remove this when updating the default llvm versions to 8 or
   # later.
-  buildPhase = lib.optionalString true ''
+  buildPhase = lib.optionalString false ''
     for i in {1..512}; do
         if ninja -j $NIX_BUILD_CORES; then
             break
@@ -111,4 +114,12 @@ stdenv.mkDerivation {
       ln -s Versions/Current/$i $base/$i
     done
   '';
+
+  meta = with lib; {
+    description = "CoreFoundation from Apple Swift Foundation framework";
+    # In fact it could build on linux and windows too, but I doubt if anyone wants it.
+    # Maybe move out of os-specific/darwin if other platforms realy needs it.
+    platforms   = platforms.darwin;
+    license     = licenses.apsl20;
+  };
 }
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 23692dd9ef76..5ea6120c9425 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -451,7 +451,6 @@ in rec {
 
         CoreFoundation = super.darwin.CoreFoundation.override {
           inherit libxml2;
-          python3 = prevStage.python3;
         };
       };
     };
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index b2b8f790b9ef..b386d7a77902 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -83,7 +83,7 @@ in
 
   CoreSymbolication = callPackage ../os-specific/darwin/CoreSymbolication { };
 
-  CoreFoundation = callPackage ../os-specific/darwin/swift-corelibs/foundation { inherit (darwin) objc4 ICU; };
+  CoreFoundation = callPackage ../os-specific/darwin/swift-corelibs/foundation { inherit (darwin) ICU; };
 
   # As the name says, this is broken, but I don't want to lose it since it's a direction we want to go in
   # libdispatch-broken = callPackage ../os-specific/darwin/swift-corelibs/libdispatch.nix { inherit (darwin) apple_sdk_sierra xnu; };
