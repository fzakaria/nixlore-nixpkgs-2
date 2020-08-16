From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigil: 0.9.14 -> 0.9.16
Date: Sun, 16 Aug 2020 11:55:17 +0000
Message-ID: <95583.patch.fecd3c6d7f01@nixpkgs.nixlore.dev>
In-Reply-To: <95583@nixpkgs.nixlore.dev>
References: <95583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95583/commits/fecd3c6d7f01aac87f4c5d31da513c0d8b903344
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addressing CVE-2019-14452
---
 pkgs/applications/editors/sigil/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/sigil/default.nix b/pkgs/applications/editors/sigil/default.nix
index ac171f60ead7..7aa36e34319f 100644
--- a/pkgs/applications/editors/sigil/default.nix
+++ b/pkgs/applications/editors/sigil/default.nix
@@ -1,15 +1,15 @@
 { stdenv, mkDerivation, fetchFromGitHub, cmake, pkgconfig, makeWrapper
 , boost, xercesc
-, qtbase, qttools, qtwebkit, qtxmlpatterns
+, qtbase, qttools, qtwebengine, qtxmlpatterns
 , python3, python3Packages
 }:
 
 mkDerivation rec {
   pname = "sigil";
-  version = "0.9.14";
+  version = "0.9.16";
 
   src = fetchFromGitHub {
-    sha256 = "0fmfbfpnmhclbbv9cbr1xnv97si6ls7331kk3ix114iqkngqwgl1";
+    sha256 = "1xxd59j21g31lp9phrf64y9zvg15g8mk6snsp3n4f6bsf44dn4ha";
     rev = version;
     repo = "Sigil";
     owner = "Sigil-Ebook";
@@ -20,7 +20,7 @@ mkDerivation rec {
   nativeBuildInputs = [ cmake pkgconfig makeWrapper ];
 
   buildInputs = [
-    boost xercesc qtbase qttools qtwebkit qtxmlpatterns
+    boost xercesc qtbase qttools qtwebengine qtxmlpatterns
     python3Packages.lxml ];
 
   dontWrapQtApps = true;
