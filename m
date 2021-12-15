From: "Kris La" <kris@microdisko.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rec before let
Date: Wed, 15 Dec 2021 17:02:06 +0000
Message-ID: <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
In-Reply-To: <150864@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864/commits/8c0b67f6c11f501ba40e22b3bb200c6df7b8d199
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libspatialaudio/default.nix          | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libspatialaudio/default.nix b/pkgs/development/libraries/libspatialaudio/default.nix
index f3e5208431b4..c8d29a87a03d 100644
--- a/pkgs/development/libraries/libspatialaudio/default.nix
+++ b/pkgs/development/libraries/libspatialaudio/default.nix
@@ -1,9 +1,8 @@
 { lib, stdenv, cmake, fetchFromGitHub, libmysofa, zlib }:
 
-let version = "0.3.0";
-in stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "libspatialaudio";
-  inherit version;
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "videolabs";
@@ -15,13 +14,12 @@ in stdenv.mkDerivation {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ libmysofa zlib ];
 
-  meta = {
+  meta = with lib; {
     description =
       "Ambisonic encoding / decoding and binauralization library in C++";
     homepage = "https://github.com/videolabs/libspatialaudio";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ krav ];
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ krav ];
   };
 }
-
