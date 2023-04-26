From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdcm: fix build on darwin
Date: Wed, 26 Apr 2023 07:07:50 +0000
Message-ID: <228280.patch.28c6334afbea@nixpkgs.nixlore.dev>
In-Reply-To: <228280@nixpkgs.nixlore.dev>
References: <228280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228280/commits/28c6334afbeadb9fc8099ca3c647a5e438e4611d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdcm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index 3cf934843010..c01910e3f39f 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -6,6 +6,7 @@
 , vtk
 , ApplicationServices
 , Cocoa
+, libiconv
 , enablePython ? false
 , python ? null
 , swig
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isDarwin [
     ApplicationServices
     Cocoa
+    libiconv
   ] ++ lib.optionals enablePython [ swig python ];
 
   meta = with lib; {
@@ -54,5 +56,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gdcm.sourceforge.net/";
     license = with licenses; [ bsd3 asl20 ];
     maintainers = with maintainers; [ tfmoraes ];
+    platforms = platforms.all;
   };
 }
