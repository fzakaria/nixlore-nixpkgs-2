From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_sile:_0.10.5_=E2=86=92_0.10.8?=
Date: Fri, 03 Jul 2020 09:35:09 +0000
Message-ID: <92152.patch.c595ce4413ae@nixpkgs.nixlore.dev>
In-Reply-To: <92152@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152/commits/c595ce4413ae3b780c978bad4ccee841f525db3d
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/sile/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
index c2ad687e1664..67b489746092 100644
--- a/pkgs/tools/typesetting/sile/default.nix
+++ b/pkgs/tools/typesetting/sile/default.nix
@@ -37,15 +37,16 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sile";
-  version = "0.10.5";
+  version = "0.10.8";
 
   src = fetchurl {
-    url = "https://github.com/sile-typesetter/sile/releases/download/v${version}/${pname}-${version}.tar.bz2";
-    sha256 = "16sb9dy0a3mq80qm9b4hjf0d2q5z1aqli439xlx75fj2y8xf4kx1";
+    url = "https://github.com/sile-typesetter/sile/releases/download/v${version}/${pname}-${version}.tar.xz";
+    sha256 = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
   };
 
   configureFlags = [
     "--with-system-luarocks"
+    "--with-manual"
   ];
 
   nativeBuildInputs = [
@@ -92,10 +93,6 @@ stdenv.mkDerivation rec {
 
   checkTarget = "check";
 
-  postInstall = ''
-    install -D -t $doc/share/doc/sile documentation/sile.pdf
-  '';
-
   # Hack to avoid TMPDIR in RPATHs.
   preFixup = ''
     rm -rf "$(pwd)" && mkdir "$(pwd)"
