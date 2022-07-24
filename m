From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr_3: 3.1.3 -> 3.1.5
Date: Sun, 24 Jul 2022 11:57:18 +0000
Message-ID: <182689.patch.e29c405d00ae@nixpkgs.nixlore.dev>
In-Reply-To: <182689@nixpkgs.nixlore.dev>
References: <182689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182689/commits/e29c405d00ae7b5e05a9eb3352366b49bae85757
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/3.nix | 26 +++++++++++-------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 3cfe173875c0..17d4382d0b93 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -9,24 +9,16 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "3.1.3";
-
-  outputs = [ "bin" "dev" "out" "doc" ];
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     rev = "v${version}";
-    sha256 = "sha256-Bi6yTcZBWTsWWMm3A7FVYblvSXKLSkHmhGvpNYGiOzE=";
+    sha256 = "sha256-mmzrMCYyAAa1z8fLZVbaTL1TZzdRaRTLgK+wzPuH4tg=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2021-45942.patch";
-      url = "https://github.com/AcademySoftwareFoundation/openexr/commit/11cad77da87c4fa2aab7d58dd5339e254db7937e.patch";
-      sha256 = "1qa8662ga5i0lyfi9mkj9s9bygdg7h1i6ahki28c664kxrlsakch";
-    })
-  ];
+  outputs = [ "bin" "dev" "out" "doc" ];
 
   # tests are determined to use /var/tmp on unix
   postPatch = ''
@@ -35,14 +27,20 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  nativeBuildInputs = [ cmake ];
-  propagatedBuildInputs = [ imath zlib ];
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    imath
+    zlib
+  ];
 
   doCheck = true;
 
   meta = with lib; {
     description = "A high dynamic-range (HDR) image file format";
-    homepage = "https://www.openexr.com/";
+    homepage = "https://www.openexr.com";
     license = licenses.bsd3;
     maintainers = with maintainers; [ paperdigits ];
     platforms = platforms.all;
