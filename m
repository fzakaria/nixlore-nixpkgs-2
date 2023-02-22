From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_gegl:_0.4.40_=E2=86=92_0.4.42?=
Date: Wed, 22 Feb 2023 21:10:42 +0000
Message-ID: <217742.patch.42b493832136@nixpkgs.nixlore.dev>
In-Reply-To: <217742@nixpkgs.nixlore.dev>
References: <217742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217742/commits/42b493832136bbbd3d826475759a7fedb9f496ea
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gegl/-/compare/GEGL_0_4_40...GEGL_0_4_42
---
 pkgs/development/libraries/gegl/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
index 5400c1de5927..9fadfe0eb991 100644
--- a/pkgs/development/libraries/gegl/default.nix
+++ b/pkgs/development/libraries/gegl/default.nix
@@ -37,25 +37,16 @@
 
 stdenv.mkDerivation rec {
   pname = "gegl";
-  version = "0.4.40";
+  version = "0.4.42";
 
   outputs = [ "out" "dev" "devdoc" ];
   outputBin = "dev";
 
   src = fetchurl {
     url = "https://download.gimp.org/pub/gegl/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "zd6A0VpJ2rmmFO+Y+ATIzm5M/hM5o8JAw08/tFQ2uF0=";
+    sha256 = "q6g6DLqmxW7cKeoi8ugXKVClO5bapRWSCD1ZIivd4C0=";
   };
 
-  patches = [
-    (fetchurl {
-      name = "libraw.patch";
-      url = "https://src.fedoraproject.org/cgit/rpms/gegl04.git/plain/"
-          + "libraw.patch?id=5efd0c16a7b0e73abcaecc48af544ef027f4531b";
-      hash = "sha256-ZgVigN1T7JmeBMwSdBsMsmXx0h7UW4Ft9HlSqeB0se8=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     gettext
