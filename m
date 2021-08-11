From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.gudhi: minor fixes from PR review
Date: Wed, 11 Aug 2021 19:25:34 +0000
Message-ID: <133539.patch.5c0698c5feea@nixpkgs.nixlore.dev>
In-Reply-To: <133539@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539/commits/5c0698c5feead94183ab8f161dcbbed30102e485
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gudhi/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gudhi/default.nix b/pkgs/development/python-modules/gudhi/default.nix
index c1f6dbbea081..03b26927cf35 100644
--- a/pkgs/development/python-modules/gudhi/default.nix
+++ b/pkgs/development/python-modules/gudhi/default.nix
@@ -37,8 +37,11 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ numpy scipy ];
   checkInputs = [ pytest ];
 
-  enableParallelBuilding = true;
-  cmakeFlags = "-DCMAKE_BUILD_TYPE=Release -DWITH_GUDHI_PYTHON=ON -DPython_ADDITIONAL_VERSIONS=3";
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DWITH_GUDHI_PYTHON=ON"
+    "-DPython_ADDITIONAL_VERSIONS=3"
+  ];
 
   preBuild = ''
     cd src/python
@@ -53,7 +56,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library for Computational Topology and Topological Data Analysis (TDA)";
-    homepage = "https://gudhi.inria.fr/python/3.4.1/";
+    homepage = "https://gudhi.inria.fr/python/latest/";
     downloadPage = "https://github.com/GUDHI/gudhi-devel";
     license = with lib.licenses; [ mit gpl3 ];
     maintainers = with lib.maintainers; [ yl3dy ];
