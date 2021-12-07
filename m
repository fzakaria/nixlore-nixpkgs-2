From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rgbds: fix build on Darwin by disabling LTO
Date: Tue, 07 Dec 2021 03:54:45 +0000
Message-ID: <149232.patch.232b674fc612@nixpkgs.nixlore.dev>
In-Reply-To: <149232@nixpkgs.nixlore.dev>
References: <149232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149232/commits/232b674fc6127cc37dfd6930559d3216a10872f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rgbds/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rgbds/default.nix b/pkgs/development/compilers/rgbds/default.nix
index 6b1c21e6e6fa..0d076f0cfae3 100644
--- a/pkgs/development/compilers/rgbds/default.nix
+++ b/pkgs/development/compilers/rgbds/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation rec {
   };
   nativeBuildInputs = [ bison flex pkg-config ];
   buildInputs = [ libpng ];
+  NIX_CFLAGS_COMPILE = lib.optional stdenv.isDarwin "-fno-lto";
   installFlags = [ "PREFIX=${placeholder "out"}" ];
 
   meta = with lib; {
@@ -28,6 +29,6 @@ stdenv.mkDerivation rec {
         This is a fork of the original RGBDS which aims to make the programs more like other UNIX tools.
       '';
     maintainers = with maintainers; [ matthewbauer NieDzejkob ];
-    platforms = platforms.linux; # v0.5.x fails on Darwin
+    platforms = platforms.all;
   };
 }
