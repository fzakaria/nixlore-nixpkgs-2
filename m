From: "Ag" <aravindmallapureddy@juspay.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Changed the source to Oberon00 and updated the buildPhase.
Date: Thu, 06 Apr 2023 15:14:20 +0000
Message-ID: <225009.patch.f4360fd871ea@nixpkgs.nixlore.dev>
In-Reply-To: <225009@nixpkgs.nixlore.dev>
References: <225009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225009/commits/f4360fd871ea020f4771ad39e2900081e74eb2e2
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/luabind/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
index 98787acc00d8..e853a9a07098 100644
--- a/pkgs/development/libraries/luabind/default.nix
+++ b/pkgs/development/libraries/luabind/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, boost-build, lua, boost }:
+{ lib, stdenv, fetchFromGitHub, boost-build, lua, boost, cmake }:
 
 stdenv.mkDerivation rec {
   pname = "luabind";
@@ -7,19 +7,19 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Oberon00";
     repo = "luabind";
-    rev = "v${version}";
-    sha256 = "sha256-U2kJ/aMszto9hmcDDhabqaB63WmLpjMn5AEJ31j+RbI=";
+    rev = "49814f6b47ed99e273edc5198a6ebd7fa19e813a";
+    sha256 = "sha256-JcOsoQHRvdzF2rsZBW6egOwIy7+7C4wy0LiYmbV590Q";
   };
 
   # patches = [ ./0.9.1_modern_boost_fix.patch ./0.9.1_boost_1.57_fix.patch ./0.9.1_discover_luajit.patch ./0.9.1_darwin_dylib.patch ];
 
-  buildInputs = [ boost-build lua boost ];
+  buildInputs = [ boost-build lua boost cmake ];
 
   propagatedBuildInputs = [ lua ];
 
-  buildPhase = "LUA_PATH=${lua} bjam release";
+  buildPhase = "LUA_PATH=${lua} cmake .";
 
-  installPhase = "LUA_PATH=${lua} bjam --prefix=$out release install";
+#  installPhase = "LUA_PATH=${lua} bjam --prefix=$out release install";
 
   passthru = {
     inherit lua;
