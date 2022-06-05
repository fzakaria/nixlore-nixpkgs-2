From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weylus: fix build with rust 1.61
Date: Sun, 05 Jun 2022 02:37:53 +0000
Message-ID: <176328.patch.7261d5cb9af1@nixpkgs.nixlore.dev>
In-Reply-To: <176328@nixpkgs.nixlore.dev>
References: <176328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176328/commits/7261d5cb9af1a161629bc1dabafd2c5b5125cb23
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/weylus/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
index 942ee2f2f5f2..1d919527d5df 100644
--- a/pkgs/applications/graphics/weylus/default.nix
+++ b/pkgs/applications/graphics/weylus/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, fetchpatch
 , rustPlatform
 , fetchFromGitHub
 , dbus
@@ -32,6 +33,14 @@ rustPlatform.buildRustPackage rec {
     sha256 = "0gq2czxvahww97j4i3k18np29zl6wx85f8253wn3ibqrpfnklz6l";
   };
 
+  patches = [
+    # remove in the next version
+    (fetchpatch {
+      url = "https://github.com/H-M-H/Weylus/commit/f6c090ce2ac1d72fbc4e2c03fed1f50c52e7bcdf.patch";
+      hash = "sha256-pWAgDdYKB1Xn1bDI9iGg7UgRGrJ2hBH9E2o8LOQoUbA=";
+    })
+  ];
+
   buildInputs = [
     ffmpeg
     x264
