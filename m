From: "Hunter Jones" <hjones2199@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wcslib: 7.3.1 -> 7.5
Date: Tue, 30 Mar 2021 21:05:44 +0000
Message-ID: <118111.patch.41785b591cf9@nixpkgs.nixlore.dev>
In-Reply-To: <118111@nixpkgs.nixlore.dev>
References: <118111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118111/commits/41785b591cf911627b2904af891f10e39d923ae6
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/wcslib/default.nix     | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/wcslib/default.nix b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
index 20cb277773f8..b16ba1117f4e 100644
--- a/pkgs/development/libraries/science/astronomy/wcslib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
@@ -2,15 +2,15 @@
 
 stdenv.mkDerivation rec {
   pname = "wcslib";
-  version = "7.3.1";
-
-  buildInputs = [ flex ];
+  version = "7.5";
 
   src = fetchurl {
     url = "ftp://ftp.atnf.csiro.au/pub/software/wcslib/${pname}-${version}.tar.bz2";
-    sha256 ="0p0bp3jll9v2094a8908vk82m7j7qkjqzkngm1r9qj1v6l6j5z6c";
+    sha256 = "1536gmcpm6pckn9xrb6j8s4pm1vryjhzvhfaj9wx3jwxcpbdy0dw";
   };
 
+  buildInputs = [ flex ];
+
   prePatch = ''
     substituteInPlace GNUmakefile --replace 2775 0775
     substituteInPlace C/GNUmakefile --replace 2775 0775
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://www.atnf.csiro.au/people/mcalabre/WCS/";
-    description = "World Coordinate System Library for Astronomy";
+    description = "World Coordinate System library for astronomy";
     longDescription = ''
       Library for world coordinate systems for spherical geometries
       and their conversion to image coordinate systems. This is the
