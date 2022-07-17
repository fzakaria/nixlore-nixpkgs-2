From: "thesola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanomsg: fix pkgconfig file
Date: Sun, 17 Jul 2022 08:20:51 +0000
Message-ID: <181813.patch.36083716c2c1@nixpkgs.nixlore.dev>
In-Reply-To: <181813@nixpkgs.nixlore.dev>
References: <181813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181813/commits/36083716c2c1b45af9c98c6de70bd4f0d13f6615
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This closes #181812 and facilitates criterion package upgrade
---
 pkgs/development/libraries/nanomsg/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nanomsg/default.nix b/pkgs/development/libraries/nanomsg/default.nix
index 2bc86edef70a..e7290d54c0b8 100644
--- a/pkgs/development/libraries/nanomsg/default.nix
+++ b/pkgs/development/libraries/nanomsg/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, cmake, fetchFromGitHub }:
+{ lib, stdenv, cmake, fetchFromGitHub, fetchpatch }:
 
 stdenv.mkDerivation rec {
   version = "1.1.5";
@@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "01ddfzjlkf2dgijrmm3j3j8irccsnbgfvjcnwslsfaxnrmrq5s64";
   };
 
+  patches = [
+    # Add pkgconfig fix from https://github.com/nanomsg/nanomsg/pull/1085
+    (fetchpatch {
+      url = "https://github.com/nanomsg/nanomsg/commit/e3323f19579529d272cb1d55bd6b653c4f34c064.patch";
+      sha256 = "URz7TAqqpKxqjgvQqNX4WNSShwiEzAvO2h0hCZ2NhVY=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
