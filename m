From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rgbds: restrict to Linux platforms
Date: Tue, 07 Dec 2021 03:54:44 +0000
Message-ID: <149232.patch.d789b72c4614@nixpkgs.nixlore.dev>
In-Reply-To: <149232@nixpkgs.nixlore.dev>
References: <149232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149232/commits/d789b72c4614fcaac27f9cd19e1131d4992f13bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rgbds/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rgbds/default.nix b/pkgs/development/compilers/rgbds/default.nix
index 7d2b8e021b48..6b1c21e6e6fa 100644
--- a/pkgs/development/compilers/rgbds/default.nix
+++ b/pkgs/development/compilers/rgbds/default.nix
@@ -9,8 +9,9 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "sha256-/GjxdB3Nt+XuKKQWjU12mS91U4FFoeP+9t0L+HsB/o8=";
   };
-  nativeBuildInputs = [ bison flex pkg-config libpng ];
-  installFlags = [ "PREFIX=\${out}" ];
+  nativeBuildInputs = [ bison flex pkg-config ];
+  buildInputs = [ libpng ];
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
 
   meta = with lib; {
     homepage = "https://rgbds.gbdev.io/";
@@ -27,6 +28,6 @@ stdenv.mkDerivation rec {
         This is a fork of the original RGBDS which aims to make the programs more like other UNIX tools.
       '';
     maintainers = with maintainers; [ matthewbauer NieDzejkob ];
-    platforms = platforms.all;
+    platforms = platforms.linux; # v0.5.x fails on Darwin
   };
 }
