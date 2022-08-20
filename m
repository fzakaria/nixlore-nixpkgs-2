From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Sat, 20 Aug 2022 01:38:41 +0000
Message-ID: <187539.patch.46ad5d792c41@nixpkgs.nixlore.dev>
In-Reply-To: <187539@nixpkgs.nixlore.dev>
References: <187539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187539/commits/46ad5d792c415eab87074518798c7a82a67cc44a
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/plzip/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/compression/plzip/default.nix b/pkgs/tools/compression/plzip/default.nix
index 7f4893113320..f8af3a26c8e1 100644
--- a/pkgs/tools/compression/plzip/default.nix
+++ b/pkgs/tools/compression/plzip/default.nix
@@ -5,20 +5,19 @@ stdenv.mkDerivation rec {
   version = "1.10";
   outputs = [ "out" "man" "info" ];
 
-  nativeBuildInputs = [ lzip texinfo ];
-  buildInputs = [ lzlib ];
-
   src = fetchurl {
     url = "mirror://savannah/lzip/plzip/plzip-${version}.tar.lz";
     sha256 = "62f16a67be0dabf0da7fd1cb7889fe5bfae3140cea6cafa1c39e7e35a5b3c661";
   };
 
+  nativeBuildInputs = [ lzip texinfo ];
+  buildInputs = [ lzlib ];
+
   enableParallelBuilding = true;
 
   meta = with lib; {
     homepage = "https://www.nongnu.org/lzip/plzip.html";
-    description =
-      "A massively parallel lossless data compressor based on the lzlib compression library";
+    description = "A massively parallel lossless data compressor based on the lzlib compression library";
     license = licenses.gpl2Plus;
     platforms = platforms.all;
     maintainers = with maintainers; [ _360ied ];
