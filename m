From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk: fix build
Date: Tue, 24 Jan 2023 19:01:41 +0000
Message-ID: <212475.patch.766d66dbe722@nixpkgs.nixlore.dev>
In-Reply-To: <212475@nixpkgs.nixlore.dev>
References: <212475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212475/commits/766d66dbe722b2d1aaf45a58a76bfe62d61d0743
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 4e22df60f533..6213c250bce5 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , runCommand
+, fetchpatch
 , fetchurl
 , perl
 , python3
@@ -97,6 +98,13 @@ stdenv.mkDerivation (finalAttrs: {
       src = ./fdo-backend-path.patch;
       wpebackend_fdo = libwpe-fdo;
     })
+
+    # NOTE: should be removed in next release
+    (fetchpatch {
+      name = "fix-build-warning-in-css-property-parser";
+      url = "https://github.com/WebKit/WebKit/commit/fe524823fc99baafa742dbd9c742d5dfd3295233.patch";
+      hash = "sha256-kumY49HN/E/8lG9yWGll9TQeJl2HJqkNGdho+ucf6qg=";
+    })
   ];
 
   preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
