From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] serenity.rootfs: support cross-compiling from darwin
Date: Sat, 13 Aug 2022 19:36:56 +0000
Message-ID: <186484.patch.8f72d38b55e5@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/8f72d38b55e5d09cf430dadc0690781a801d2197
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/serenity/default.nix | 19 ++++++++++++-------
 pkgs/os-specific/serenity/rootfs.nix  |  5 ++++-
 pkgs/top-level/all-packages.nix       |  2 +-
 3 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/serenity/default.nix b/pkgs/os-specific/serenity/default.nix
index 7c8c62d57f30..5655e3a845ac 100644
--- a/pkgs/os-specific/serenity/default.nix
+++ b/pkgs/os-specific/serenity/default.nix
@@ -4,8 +4,7 @@
 , runCommand
 , callPackage
 , buildPackages
-, pkgsBuildBuild
-, removeReferencesTo
+, patchelf
 }:
 let
   rev = "0bbd9040efbe97850a18a49a9cea25498d727f13";
@@ -41,11 +40,8 @@ let
 
       dontUnpack = true;
 
-      buildInputs = builtins.attrValues deps;
-
       nativeBuildInputs = [
-        removeReferencesTo
-        pkgsBuildBuild.autoPatchelfHook
+        patchelf
       ];
 
       installPhase = ''
@@ -61,7 +57,10 @@ let
       '';
 
       preFixup = ''
-        find $out/lib -type f -exec remove-references-to -t ${rootfs} {} +
+        for i in $out/lib/*.so*; do
+          echo "setting RPATH of $i"
+          patchelf  --set-rpath "${lib.makeLibraryPath (builtins.attrValues deps)}" $i || true
+        done
       '';
 
       meta = with lib; {
@@ -97,12 +96,18 @@ let
     pname = "DynamicLoader";
     inherit version;
 
+    nativeBuildInputs = [ patchelf ];
+
     dontUnpack = true;
     installPhase = ''
       mkdir -p $out/lib
       cp -r ${rootfs}/lib/Loader.* $out/lib
     '';
 
+    preFixup = ''
+      patchelf --set-rpath "" $out/lib/Loader.so
+    '';
+
     meta = with lib; {
       description = "Dynamic loader for SerenityOS";
       homepage = "https://serenityos.org";
diff --git a/pkgs/os-specific/serenity/rootfs.nix b/pkgs/os-specific/serenity/rootfs.nix
index 39e91d4e51ae..2ef1611a5343 100644
--- a/pkgs/os-specific/serenity/rootfs.nix
+++ b/pkgs/os-specific/serenity/rootfs.nix
@@ -20,13 +20,16 @@ stdenv.mkDerivation rec {
       --replace "gcc-ar" "ar" \
       --replace "gcc-nm" "nm" \
       --replace "gcc-ranlib" "ranlib"
+    # don't build darwin-specific host development tools
+    substituteInPlace Userland/Libraries/LibCore/CMakeLists.txt \
+      --replace "APPLE" "FALSE"
     echo "" > Userland/Libraries/LibC/stubs.cpp
     echo "" > Tests/LibELF/CMakeLists.txt
   '';
 
   depsBuildBuild =
     [
-      buildPackages.stdenv.cc
+      buildPackages.gccStdenv.cc
       pkgsBuildBuild.cmake
       pkgsBuildBuild.ninja
     ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a90f4571d283..2ecb1484cc42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40881,7 +40881,7 @@ with pkgs;
 
   serenity = callPackage ../os-specific/serenity { };
   serenityCross = callPackage ../os-specific/serenity {
-    stdenv = crossLibcStdenv;
+    stdenv = gccCrossLibcStdenv;
   };
 
   omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { };
