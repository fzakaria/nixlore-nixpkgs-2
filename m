From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 23 Dec 2020 05:05:10 +0000
Message-ID: <107441.patch.8b91d886e7c8@nixpkgs.nixlore.dev>
In-Reply-To: <107441@nixpkgs.nixlore.dev>
References: <107441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107441/commits/8b91d886e7c8a69f1ace0c4d75f34c31410a9fad
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/logic/mcrl2/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/mcrl2/default.nix b/pkgs/applications/science/logic/mcrl2/default.nix
index da6c81557faf..cc08a5185aec 100644
--- a/pkgs/applications/science/logic/mcrl2/default.nix
+++ b/pkgs/applications/science/logic/mcrl2/default.nix
@@ -1,20 +1,17 @@
-{stdenv, fetchurl, cmake, libGLU, libGL, qt5, boost }:
+{ stdenv, fetchurl, cmake, libGLU, libGL, qt5, boost }:
 
 stdenv.mkDerivation rec {
-  version = "202006";
   pname = "mcrl2";
+  version = "202006.0";
 
   src = fetchurl {
-    url = "https://www.mcrl2.org/download/release/mcrl2-${version}.0.tar.gz";
+    url = "https://www.mcrl2.org/download/release/mcrl2-${version}.tar.gz";
     sha256 = "167ryrzk1a2j53c2j198jlxa98amcaym070gkcj730619gymv5zl";
   };
 
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
   buildInputs = [ cmake libGLU libGL qt5.qtbase boost ];
 
-  enableParallelBuilding = true;
-
-
   meta = with stdenv.lib; {
     description = "A toolset for model-checking concurrent systems and protocols";
     longDescription = ''
