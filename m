From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] clementine: pass all gst packages the same way
Date: Fri, 05 Nov 2021 09:15:17 +0000
Message-ID: <144722.patch.b792b41fb749@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/b792b41fb74915082f2bdab17a84b33a610839f7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/clementine/default.nix | 9 ++++-----
 pkgs/top-level/all-packages.nix                | 2 --
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 550100574db4..5d0c4719a233 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -33,7 +33,6 @@
 , sparsehash
 , config
 , makeWrapper
-, gst_plugins
 
 , util-linux
 , libunwind
@@ -91,6 +90,9 @@ let
     gettext
     glew
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
     gst_all_1.gstreamer
     gvfs
     libechonest
@@ -126,10 +128,7 @@ let
   free = mkDerivation {
     pname = "clementine-free";
     inherit version;
-    inherit src patches nativeBuildInputs postPatch;
-
-    # gst_plugins needed for setup-hooks
-    buildInputs = buildInputs ++ gst_plugins;
+    inherit src patches buildInputs nativeBuildInputs postPatch;
 
     preConfigure = ''
       rm -rf ext/{,lib}clementine-spotifyblob
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20caea620ec2..1c7b94e3573d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3934,8 +3934,6 @@ with pkgs;
   cksfv = callPackage ../tools/networking/cksfv { };
 
   clementine = libsForQt514.callPackage ../applications/audio/clementine {
-    gst_plugins =
-      with gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-libav ];
     protobuf = protobuf3_14;
   };
 
