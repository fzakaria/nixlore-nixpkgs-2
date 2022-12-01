From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloop: rewrite to build native image instead of downloading
Date: Thu, 01 Dec 2022 01:11:49 +0000
Message-ID: <203844.patch.892217ffb26e@nixpkgs.nixlore.dev>
In-Reply-To: <203844@nixpkgs.nixlore.dev>
References: <203844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203844/commits/892217ffb26ed5cc60ca02fd10ba6bce62a9993b
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bloop/default.nix    | 74 +++++++++++++------
 1 file changed, 50 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
index bdc2fcce3ca4..b83ec9590e89 100644
--- a/pkgs/development/tools/build-managers/bloop/default.nix
+++ b/pkgs/development/tools/build-managers/bloop/default.nix
@@ -1,21 +1,29 @@
 { stdenv
+, coursier
 , fetchurl
 , autoPatchelfHook
 , installShellFiles
-, makeWrapper
 , jre
 , lib
-, zlib
+, buildGraalvmNativeImage
+  # it's be nice to get rid of this directly here
+, graalvm11-ce
 }:
 
-stdenv.mkDerivation rec {
-  pname = "bloop";
+let
   version = "1.5.4";
-
-  platform =
-    if stdenv.isLinux && stdenv.isx86_64 then "x86_64-pc-linux"
-    else if stdenv.isDarwin && stdenv.isx86_64 then "x86_64-apple-darwin"
-    else throw "unsupported platform";
+  deps = stdenv.mkDerivation {
+    name = "bloop-deps-${version}";
+    buildCommand = ''
+      export COURSIER_CACHE=$(pwd)
+      ${coursier}/bin/cs fetch ch.epfl.scala:bloopgun_2.13:${version} > deps
+      mkdir -p $out/share/java
+      cp $(< deps) $out/share/java/
+    '';
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = "sha256-yer4ys31/1AhwbXU6j4yDaTv61QIwvtagTIVYhxGWRo=";
+  };
 
   bloop-bash = fetchurl {
     url = "https://github.com/scalacenter/bloop/releases/download/v${version}/bash-completions";
@@ -31,27 +39,46 @@ stdenv.mkDerivation rec {
     url = "https://github.com/scalacenter/bloop/releases/download/v${version}/zsh-completions";
     sha256 = "sha256-WNMsPwBfd5EjeRbRtc06lCEVI2FVoLfrqL82OR0G7/c=";
   };
+in
+buildGraalvmNativeImage {
+  pname = "bloop";
+  inherit version;
 
-  bloop-binary = fetchurl rec {
-    url = "https://github.com/scalacenter/bloop/releases/download/v${version}/bloop-${platform}";
-    sha256 =
-      if stdenv.isLinux && stdenv.isx86_64 then "sha256-q8K5dzzLhQ8T6VzhoJ5iGk0yz9pOPrP/V4eiTwyzlgo="
-      else if stdenv.isDarwin && stdenv.isx86_64 then "sha256-7zTKOAnlQWk9BbdBZLBfSLyBhFqhkscbcHN1zVTjDjQ="
-      else throw "unsupported platform";
-  };
+  # not used, only there to satisfy buildGraalvmNativeImage's inputs
+  src = "";
+
+  buildInputs = [ deps ];
+
+  nativeImageBuildArgs = [
+    "-H:CLibraryPath=${lib.getLib graalvm11-ce}/lib"
+    (lib.optionalString stdenv.isDarwin "-H:-CheckToolchain")
+    "-H:Name=bloop"
+    "--verbose"
+  ];
 
-  dontUnpack = true;
-  nativeBuildInputs = [ installShellFiles makeWrapper ]
+  extraNativeImageBuildArgs = [
+    "-H:+ReportExceptionStackTraces"
+    "-H:Log=registerResource:"
+    "--no-fallback"
+    "--no-server"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    native-image bloop.bloopgun.Bloopgun -cp $CLASSPATH ''${nativeImageBuildArgs[@]}
+
+    runHook postBuild
+  '';
+
+  nativeBuildInputs = [ installShellFiles ]
     ++ lib.optional stdenv.isLinux autoPatchelfHook;
-  buildInputs = [ stdenv.cc.cc.lib zlib ];
   propagatedBuildInputs = [ jre ];
 
   installPhase = ''
     runHook preInstall
 
-    install -D -m 0755 ${bloop-binary} $out/.bloop-wrapped
-
-    makeWrapper $out/.bloop-wrapped $out/bin/bloop
+    install -D -m 0755 bloop $out/bin/bloop
 
     #Install completions
     installShellCompletion --name bloop --bash ${bloop-bash}
@@ -63,10 +90,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://scalacenter.github.io/bloop/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.asl20;
     description = "A Scala build server and command-line tool to make the compile and test developer workflows fast and productive in a build-tool-agnostic way";
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ kubukoz tomahna ];
   };
 }
