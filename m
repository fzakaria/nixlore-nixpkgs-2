From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] skia: wuffs is needed for GIF decoding
Date: Mon, 01 May 2023 12:42:42 +0000
Message-ID: <229279.patch.3a71667b9ddb@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279/commits/3a71667b9ddbf4cb36c88a8524241d0fd9181173
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/skia/generic.nix       | 4 ++++
 pkgs/development/libraries/skia/skia-deps-m87.nix | 7 ++++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/skia/generic.nix b/pkgs/development/libraries/skia/generic.nix
index 352cc1de2d34..8e433a762209 100644
--- a/pkgs/development/libraries/skia/generic.nix
+++ b/pkgs/development/libraries/skia/generic.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation {
     ln -s ${dng_sdk} third_party/externals/dng_sdk
     ln -s ${piex} third_party/externals/piex
     ln -s ${sfntly} third_party/externals/sfntly
+  '' + lib.optionalString (depSrcs ? wuffs) ''
+    ln -s ${wuffs} third_party/externals/wuffs
   '';
 
   gnFlags = [
@@ -71,6 +73,8 @@ stdenv.mkDerivation {
     "is_official_build=true"
     "extra_cflags=[\"-I${harfbuzzFull.dev}/include/harfbuzz\"]"
     "skia_enable_tools=true"
+  ] ++ lib.optionals (depSrcs ? wuffs) [
+    "skia_use_wuffs=true"
   ];
 
   ninjaFlags = [
diff --git a/pkgs/development/libraries/skia/skia-deps-m87.nix b/pkgs/development/libraries/skia/skia-deps-m87.nix
index b14c76d0829b..a2308110ab92 100644
--- a/pkgs/development/libraries/skia/skia-deps-m87.nix
+++ b/pkgs/development/libraries/skia/skia-deps-m87.nix
@@ -1,5 +1,5 @@
 { fetchgit }:
-# ./make-deps.sh 'angle2|dng_sdk|piex|sfntly' chrome/m87
+# ./make-deps.sh 'angle2|dng_sdk|piex|sfntly|wuffs' chrome/m87
 {
   angle2 = fetchgit {
     url = "https://chromium.googlesource.com/angle/angle.git";
@@ -21,4 +21,9 @@
     rev = "b55ff303ea2f9e26702b514cf6a3196a2e3e2974";
     sha256 = "1qi5rfzmwfrji46x95g6dsb03i1v26700kifl2hpgm3pqhr7afpz";
   };
+  wuffs = fetchgit {
+    url = "https://skia.googlesource.com/external/github.com/google/wuffs.git";
+    rev = "00cc8a50aa0c86b6bcb37e9ece8fb100047cc17b";
+    sha256 = "0z0shsyf3hycknfd55n9bh4ixsxb8j5v51dbhkkclyz740z5jlzz";
+  };
 }
