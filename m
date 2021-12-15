From: "Kris La" <kris@microdisko.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] formatting;add maintainer;cmake is nativeBuildInput
Date: Wed, 15 Dec 2021 17:02:05 +0000
Message-ID: <150864.patch.f48f6db38feb@nixpkgs.nixlore.dev>
In-Reply-To: <150864@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864/commits/f48f6db38febf7f9225981e4b6dd94d3c58b0e5f
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libspatialaudio/default.nix      | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libspatialaudio/default.nix b/pkgs/development/libraries/libspatialaudio/default.nix
index 9f3453d51308..f3e5208431b4 100644
--- a/pkgs/development/libraries/libspatialaudio/default.nix
+++ b/pkgs/development/libraries/libspatialaudio/default.nix
@@ -1,14 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libmysofa, zlib }:
-stdenv.mkDerivation {
-  name = "libspatialaudio";
+{ lib, stdenv, cmake, fetchFromGitHub, libmysofa, zlib }:
+
+let version = "0.3.0";
+in stdenv.mkDerivation {
+  pname = "libspatialaudio";
+  inherit version;
+
   src = fetchFromGitHub {
     owner = "videolabs";
     repo = "libspatialaudio";
-    rev = "0.3.0";
+    rev = version;
     hash = "sha256-sPnQPD41AceXM4uGqWXMYhuQv0TUkA6TZP8ChxUFIoI=";
   };
-  buildInputs = [ cmake libmysofa zlib ];
-  configurePhase = "cmake -DCMAKE_INSTALL_PREFIX=$out .";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libmysofa zlib ];
 
   meta = {
     description =
@@ -16,6 +21,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/videolabs/libspatialaudio";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ krav ];
   };
 }
 
