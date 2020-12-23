From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcrl2: 201707 -> 202006
Date: Wed, 23 Dec 2020 05:05:09 +0000
Message-ID: <107441.patch.607f41d59504@nixpkgs.nixlore.dev>
In-Reply-To: <107441@nixpkgs.nixlore.dev>
References: <107441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107441/commits/607f41d595045ad363394da1e7e1b568705dcb83
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/mcrl2/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/logic/mcrl2/default.nix b/pkgs/applications/science/logic/mcrl2/default.nix
index eb83eaf79c55..da6c81557faf 100644
--- a/pkgs/applications/science/logic/mcrl2/default.nix
+++ b/pkgs/applications/science/logic/mcrl2/default.nix
@@ -1,19 +1,20 @@
-{stdenv, fetchurl, cmake, libGLU, libGL, qt5, boost}:
+{stdenv, fetchurl, cmake, libGLU, libGL, qt5, boost }:
 
 stdenv.mkDerivation rec {
-  version = "201707";
-  build_nr = "1";
+  version = "202006";
   pname = "mcrl2";
 
   src = fetchurl {
-    url = "https://www.mcrl2.org/download/release/mcrl2-${version}.${build_nr}.tar.gz";
-    sha256 = "1c8h94ja7271ph61zrcgnjgblxppld6v22f7f900prjgzbcfy14m";
+    url = "https://www.mcrl2.org/download/release/mcrl2-${version}.0.tar.gz";
+    sha256 = "167ryrzk1a2j53c2j198jlxa98amcaym070gkcj730619gymv5zl";
   };
 
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
   buildInputs = [ cmake libGLU libGL qt5.qtbase boost ];
 
   enableParallelBuilding = true;
 
+
   meta = with stdenv.lib; {
     description = "A toolset for model-checking concurrent systems and protocols";
     longDescription = ''
