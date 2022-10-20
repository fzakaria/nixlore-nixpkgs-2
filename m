From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cogl: cleanup
Date: Thu, 20 Oct 2022 00:57:24 +0000
Message-ID: <196849.patch.bc0889b9e287@nixpkgs.nixlore.dev>
In-Reply-To: <196849@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849/commits/bc0889b9e2877cb7e18b84bcf2fdeb6336a332cc
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cogl/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
index 82b1fd1a0a1f..74f09ce29283 100644
--- a/pkgs/development/libraries/cogl/default.nix
+++ b/pkgs/development/libraries/cogl/default.nix
@@ -59,14 +59,13 @@ stdenv.mkDerivation rec {
     "--enable-kms-egl-platform"
     "--enable-wayland-egl-platform"
     "--enable-wayland-egl-server"
-  ] ++ lib.optionals gstreamerSupport [
-    "--enable-cogl-gst"
-  ] ++ lib.optionals (!stdenv.isDarwin) [
     "--enable-gles1"
     "--enable-gles2"
   ] ++ lib.optionals stdenv.isDarwin [
     "--disable-glx"
     "--without-x"
+  ] ++ lib.optionals gstreamerSupport [
+    "--enable-cogl-gst"
   ];
 
   # TODO: this shouldn't propagate so many things
