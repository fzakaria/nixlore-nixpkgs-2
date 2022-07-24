From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grpcio: add patch to fix armv6l build
Date: Sun, 24 Jul 2022 02:48:00 +0000
Message-ID: <182652.patch.cdd0cde3051c@nixpkgs.nixlore.dev>
In-Reply-To: <182652@nixpkgs.nixlore.dev>
References: <182652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182652/commits/cdd0cde3051ccf87967085cd5c55e2be62c15dec
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a patch to fix the libatomic check, which was broken for platforms that
actually require libatomic (pretty much only armv6l). The patch has been
submitted upstream.
---
 pkgs/development/python-modules/grpcio/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index dadb9b527620..0ad6cabd9515 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv
 , buildPythonPackage
+, fetchpatch
 , grpc
 , six
 , protobuf
@@ -17,6 +18,15 @@ buildPythonPackage rec {
   inherit (grpc) src version;
   pname = "grpcio";
 
+  patches = [
+    # Fix build on armv6l
+    # https://github.com/grpc/grpc/pull/30401
+    (fetchpatch {
+      url = "https://github.com/grpc/grpc/commit/65dc9f3edeee4c2d0e9b30d5a3ee63175437bea3.patch";
+      hash = "sha256-pS4FsCcSjmjSs3J5Y96UonkxqPwfpkyhrEM0t6HaMd0=";
+    })
+  ];
+
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [ cython pkg-config ];
