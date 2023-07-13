From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/55] libwebp: revert the .pc changes from 1.3.1
Date: Thu, 13 Jul 2023 13:41:44 +0000
Message-ID: <243275.patch.c05ddc6b138c@nixpkgs.nixlore.dev>
In-Reply-To: <243275@nixpkgs.nixlore.dev>
References: <243275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243275/commits/c05ddc6b138c0e8d400ef608912355c908a01af7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build of chafa and swayimg.  On nixpkgs master we should
probably fix those instead.  See the discussion on PR #240893
---
 pkgs/development/libraries/libwebp/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/libwebp/default.nix b/pkgs/development/libraries/libwebp/default.nix
index 39a7ab3ba45b..89cbae6e1a5d 100644
--- a/pkgs/development/libraries/libwebp/default.nix
+++ b/pkgs/development/libraries/libwebp/default.nix
@@ -11,6 +11,7 @@
 , libwebpmuxSupport ? true # Build libwebpmux
 , libwebpdemuxSupport ? true # Build libwebpdemux
 , libwebpdecoderSupport ? true # Build libwebpdecoder
+, fetchpatch
 
 # for passthru.tests
 , freeimage
@@ -36,6 +37,16 @@ stdenv.mkDerivation rec {
     hash   = "sha256-Q94avvKjPdwdGt5ADo30cf2V4T7MCTubDHJxTtbG4xQ=";
   };
 
+  patches = [
+    # Avoid unnecessary and disruptive change on stable nixpkgs.
+    (fetchpatch {
+      name = "revert-pkgconfig-changes.patch";
+      url = "https://github.com/webmproject/libwebp/commit/31c28db53c6fa3be7026212fdd1526280e3f0f52.patch";
+      revert = true;
+      hash = "sha256-yy/T0IZolk5JLbVRevtLWErOSVQIZqNRg/a6J6JHDHg=";
+    })
+  ];
+
   configureFlags = [
     (lib.enableFeature threadingSupport "threading")
     (lib.enableFeature openglSupport "gl")
