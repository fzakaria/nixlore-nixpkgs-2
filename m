From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/37] libdeflate: patch add option to disable shlibs
Date: Sun, 29 Aug 2021 17:59:27 +0000
Message-ID: <136107.patch.c22352e4e92d@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/c22352e4e92de2ae6af9d5d0fe6ebbbfb959df6d
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdeflate/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
index d7a4aa91fb54..be8fb99aac55 100644
--- a/pkgs/development/libraries/libdeflate/default.nix
+++ b/pkgs/development/libraries/libdeflate/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, fixDarwinDylibNames }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, fixDarwinDylibNames }:
 
 stdenv.mkDerivation rec {
   pname = "libdeflate";
@@ -10,6 +10,15 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "1hnn1yd9s5h92xs72y73izak47kdz070kxkw3kyz2d3az6brfdgh";
   };
+  # Waiting for PR https://github.com/ebiggers/libdeflate/pull/135
+  patches = lib.optional stdenv.hostPlatform.isStatic
+  (fetchpatch {
+    url = "https://github.com/ebiggers/libdeflate/pull/135/commits/030310477a9ec82a264f4009c9f3acf195a1af8a.patch";
+    sha256 = "0wlqj0qbvp2b60a4mngkjhh5qwygfi5caayb4y5i2a8lpal4dsxf";
+  });
+  makeFlags = lib.optional stdenv.hostPlatform.isStatic [
+    "DONTBUILD_SHARED_LIBS=1"
+  ];
 
   postPatch = ''
     substituteInPlace Makefile --replace /usr/local $out
