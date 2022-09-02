From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vapoursynth: plugins partial fix for darwin
Date: Fri, 02 Sep 2022 11:52:40 +0000
Message-ID: <189446.patch.139fef7ba21d@nixpkgs.nixlore.dev>
In-Reply-To: <189446@nixpkgs.nixlore.dev>
References: <189446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189446/commits/139fef7ba21ddddd025060ad4a5f37cac15d463c
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vapoursynth/default.nix     |  2 +-
 .../libraries/vapoursynth/plugin-interface.nix         | 10 ++++++----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
index 74d77a18ec0e..a63af5f51219 100644
--- a/pkgs/development/libraries/vapoursynth/default.nix
+++ b/pkgs/development/libraries/vapoursynth/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
     withPlugins = import ./plugin-interface.nix {
       inherit lib python3 buildEnv writeText runCommandCC stdenv runCommand
-        vapoursynth makeWrapper withPlugins;
+        vapoursynth makeWrapper patchelf withPlugins;
     };
   };
 
diff --git a/pkgs/development/libraries/vapoursynth/plugin-interface.nix b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
index 95df3c97747f..98c17a171d99 100644
--- a/pkgs/development/libraries/vapoursynth/plugin-interface.nix
+++ b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
@@ -1,5 +1,5 @@
 { lib, python3, buildEnv, writeText, runCommandCC, stdenv, runCommand
-, vapoursynth, makeWrapper, withPlugins }:
+, vapoursynth, makeWrapper, patchelf, withPlugins }:
 
 plugins: let
   pythonEnvironment = python3.buildEnv.override {
@@ -39,12 +39,12 @@ plugins: let
   ext = stdenv.targetPlatform.extensions.sharedLibrary;
 in
 runCommand "${vapoursynth.name}-with-plugins" {
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ] ++ (lib.optionals (!stdenv.isDarwin) [ patchelf ]);
   passthru = {
     inherit python3;
     withPlugins = plugins': withPlugins (plugins ++ plugins');
   };
-} ''
+} (''
   mkdir -p \
     $out/bin \
     $out/lib/pkgconfig \
@@ -69,6 +69,7 @@ runCommand "${vapoursynth.name}-with-plugins" {
       ln -s $pythonPlugin $out/''${pythonPlugin#"${pythonEnvironment}/"}
   done
 
+'' + (lib.optionalString (!stdenv.isDarwin) ''
   for binaryFile in \
       lib/libvapoursynth${ext} \
       lib/libvapoursynth-script${ext}.0.0.0
@@ -95,6 +96,7 @@ runCommand "${vapoursynth.name}-with-plugins" {
           --output $out/$binaryFile \
           ${vapoursynth}/$binaryFile
   done
+'') + ''
 
   ln -s \
       ${pluginLoader}/lib/libvapoursynth-nix-plugins${ext} \
@@ -110,4 +112,4 @@ runCommand "${vapoursynth.name}-with-plugins" {
 
   makeWrapper $out/bin/.vspipe-wrapped $out/bin/vspipe \
       --prefix PYTHONPATH : $out/${python3.sitePackages}
-''
+'')
