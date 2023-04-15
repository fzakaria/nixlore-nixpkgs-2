From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: Add lldb support
Date: Sat, 15 Apr 2023 23:19:11 +0000
Message-ID: <226369.patch.3d1c69b9b518@nixpkgs.nixlore.dev>
In-Reply-To: <226369@nixpkgs.nixlore.dev>
References: <226369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226369/commits/3d1c69b9b518af45d012948971707f4d06a29106
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the lldb-based debugger in Ghidra requires some care. The native
interface needs to match the used lldb version, a library needs to be
built and everything required needs to be on the path.

I was able to get into an lldb debugging session with this change. I was
not able to set breakpoints or go any further. I hope this is an
improvement nonetheless.
---
 pkgs/tools/security/ghidra/build.nix | 35 ++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 4226189f8c69..36be42d39575 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -1,19 +1,17 @@
 { stdenv
-, fetchzip
-, fetchurl
 , fetchFromGitHub
 , lib
 , gradle_7
+, llvmPackages_latest
 , perl
 , makeWrapper
 , openjdk17
 , unzip
 , makeDesktopItem
-, autoPatchelfHook
 , icoutils
 , xcbuild
 , protobuf3_17
-, libredirect
+, swig4
 }:
 
 let
@@ -109,11 +107,15 @@ HERE
     outputHash = "sha256-Z4RS3IzDP8V3SrrwOuX/hTlX7fs3woIhR8GPK/tFAzs=";
   };
 
-in stdenv.mkDerivation rec {
+  lldb = llvmPackages_latest.lldb;
+  # Extract llvm source
+  llvm-src = llvmPackages_latest.llvm.monorepoSrc;
+
+in stdenv.mkDerivation {
   inherit pname version src;
 
   nativeBuildInputs = [
-    gradle unzip makeWrapper icoutils
+    gradle unzip makeWrapper icoutils swig4
   ] ++ lib.optional stdenv.isDarwin xcbuild;
 
   dontStrip = true;
@@ -121,6 +123,10 @@ in stdenv.mkDerivation rec {
   patches = [ ./0001-Use-protobuf-gradle-plugin.patch ];
   postPatch = fixProtoc;
 
+  # Ghidra/Debug/Debugger-swig-lldb/src/main/cpp/LLDBWrapJava.cpp:14950
+  # error: format not a string literal and no format arguments [-Werror=format-security]
+  env.NIX_CFLAGS_COMPILE = "-Wno-format-security";
+
   buildPhase = ''
     export HOME="$NIX_BUILD_TOP/home"
     mkdir -p "$HOME"
@@ -131,6 +137,17 @@ in stdenv.mkDerivation rec {
     sed -i "s#mavenLocal()#mavenLocal(); maven { url '${deps}/maven' }#g" build.gradle
 
     gradle --offline --no-daemon --info -Dorg.gradle.java.home=${openjdk17} buildGhidra
+
+    # Build lldb support as explained in
+    # https://github.com/NationalSecurityAgency/ghidra/blob/master/Ghidra/Debug/Debugger-swig-lldb/InstructionsForBuildingLLDBInterface.txt
+    export LLVM_HOME="${llvm-src}"
+    export LLVM_BUILD="${lldb.lib}"
+    pushd Ghidra/Debug/Debugger-swig-lldb
+    gradle --offline --no-daemon --info -Dorg.gradle.java.home=${openjdk17} generateSwig
+    cp -a build/generated/src/main src
+    rm -rf build/generated/src/main
+    gradle --offline --no-daemon --info -Dorg.gradle.java.home=${openjdk17} buildNatives
+    popd
   '';
 
   installPhase = ''
@@ -145,6 +162,8 @@ in stdenv.mkDerivation rec {
 
     ln -s ${desktopItem}/share/applications/* $out/share/applications
 
+    cp -a Ghidra/Debug/Debugger-swig-lldb/build/os/*/* $out/lib/
+
     icotool -x "Ghidra/RuntimeScripts/Windows/support/ghidra.ico"
     rm ghidra_4_40x40x32.png
     for f in ghidra_*.png; do
@@ -158,7 +177,9 @@ in stdenv.mkDerivation rec {
     mkdir -p "$out/bin"
     ln -s "${pkg_path}/ghidraRun" "$out/bin/ghidra"
     wrapProgram "${pkg_path}/support/launch.sh" \
-      --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
+      --prefix PATH : ${lib.makeBinPath [ openjdk17 ]} \
+      --prefix LD_LIBRARY_PATH : $out/lib:${lib.makeLibraryPath [ lldb.lib ]} \
+      --set LLDB_DEBUGSERVER_PATH ${lldb}/bin/lldb-server
   '';
 
   meta = with lib; {
