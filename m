From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] impressive: 0.12.1 -> 0.13.0-beta2
Date: Sun, 23 Jan 2022 15:01:30 +0000
Message-ID: <156327.patch.0f09fb54d0de@nixpkgs.nixlore.dev>
In-Reply-To: <156327@nixpkgs.nixlore.dev>
References: <156327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156327/commits/0f09fb54d0dec50d3dd9f79bf5762c1b37a8b273
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/impressive/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/impressive/default.nix b/pkgs/applications/office/impressive/default.nix
index f46d893d8948..09251ff3c9b6 100644
--- a/pkgs/applications/office/impressive/default.nix
+++ b/pkgs/applications/office/impressive/default.nix
@@ -1,9 +1,9 @@
-{ fetchurl, stdenv, python2, makeWrapper, lib
+{ fetchurl, stdenv, python3, makeWrapper, lib
 , SDL, ghostscript, pdftk, dejavu_fonts }:
 
 let
-  version = "0.12.1";
-  pythonEnv = python2.withPackages (ps: with ps; [pyopengl pygame pillow]);
+  version = "0.13.0-beta2";
+  pythonEnv = python3.withPackages (ps: with ps; [pyopengl pygame pillow]);
 in stdenv.mkDerivation {
     # This project was formerly known as KeyJNote.
     # See http://keyj.emphy.de/apple-lawsuit/ for details.
@@ -13,7 +13,7 @@ in stdenv.mkDerivation {
 
     src = fetchurl {
       url = "mirror://sourceforge/impressive/Impressive-${version}.tar.gz";
-      sha256 = "1r7ihv41awnlnlry1kymb8fka053wdhzibfwcarn78rr3vs338vl";
+      sha256 = "042a84yl1pfk7dmac4rgf5dlgbdvhv3i5zq5fqayg2yb278lb91q";
     };
 
     nativeBuildInputs = [ makeWrapper ];
@@ -31,7 +31,7 @@ in stdenv.mkDerivation {
 
     installPhase = ''
       mkdir -p "$out/bin" "$out/share/doc/impressive" "$out/share/man/man1"
-      mv impressive.py "$out/bin/impressive"
+      install -m 0755 impressive.py "$out/bin/impressive"
       mv impressive.1 "$out/share/man/man1"
       mv changelog.txt impressive.html license.txt "$out/share/doc/impressive"
 
