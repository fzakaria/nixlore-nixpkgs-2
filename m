From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] skia: use gnConfigurePhase and ninjaBuildPhase
Date: Mon, 01 May 2023 12:42:37 +0000
Message-ID: <229279.patch.b6918c9043e6@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279/commits/b6918c9043e6e8bda28783a0e34b1184d1524b9c
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/aseprite/skia.nix |  3 +++
 pkgs/development/libraries/skia/generic.nix | 24 ++++++++++++---------
 2 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/aseprite/skia.nix b/pkgs/applications/editors/aseprite/skia.nix
index 34a8fe804def..272b646f69e2 100644
--- a/pkgs/applications/editors/aseprite/skia.nix
+++ b/pkgs/applications/editors/aseprite/skia.nix
@@ -17,6 +17,9 @@ skia_m102.overrideAttrs (oldAttrs: {
     # Glob will match all subdirs.
     shopt -s globstar
 
+    # gnConfigurePhase leaves us in out/Release, go back up.
+    cd ../..
+
     # All these paths are used in some way when building aseprite.
     cp -r --parents -t $out/ \
       include/codec \
diff --git a/pkgs/development/libraries/skia/generic.nix b/pkgs/development/libraries/skia/generic.nix
index 2c7aa41b72a5..3a689f548c32 100644
--- a/pkgs/development/libraries/skia/generic.nix
+++ b/pkgs/development/libraries/skia/generic.nix
@@ -60,24 +60,28 @@ stdenv.mkDerivation {
     ln -s ${sfntly} third_party/externals/sfntly
   '';
 
-  configurePhase = ''
-    runHook preConfigure
-    gn gen out/Release --args="is_debug=false is_official_build=true extra_cflags=[\"-I${harfbuzzFull.dev}/include/harfbuzz\"]"
-    runHook postConfigure
-  '';
+  gnFlags = [
+    "is_debug=false"
+    "is_official_build=true"
+    "extra_cflags=[\"-I${harfbuzzFull.dev}/include/harfbuzz\"]"
+  ];
 
-  buildPhase = ''
-    runHook preBuild
-    ninja -C out/Release skia modules
-    runHook postBuild
-  '';
+  ninjaFlags = [
+    "skia"
+    "modules"
+  ];
 
   installPhase = ''
     runHook preInstall
+
+    # gnConfigurePhase leaves us in out/Release, go back up.
+    cd ../..
+
     mkdir -p $out
     cp -r --parents -t $out/ \
       include \
       out/Release/libskia.a
+
     runHook postInstall
   '';
 
