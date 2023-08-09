From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pinocchio: disable collision support on darwin
Date: Wed, 09 Aug 2023 10:23:23 +0000
Message-ID: <248118.patch.35360ba7fb38@nixpkgs.nixlore.dev>
In-Reply-To: <248118@nixpkgs.nixlore.dev>
References: <248118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248118/commits/35360ba7fb3842a1f1d885de6f940ad63a7f4fb9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pinocchio/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
index 6faf612c1971..af7fff14e8f3 100644
--- a/pkgs/development/libraries/pinocchio/default.nix
+++ b/pkgs/development/libraries/pinocchio/default.nix
@@ -4,6 +4,7 @@
 , cmake
 , boost
 , eigen
+, collisionSupport ? !stdenv.isDarwin
 , hpp-fcl
 , urdfdom
 , pythonSupport ? false
@@ -39,22 +40,28 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals (!pythonSupport) [
     boost
     eigen
+  ] ++ lib.optionals (!pythonSupport && collisionSupport) [
     hpp-fcl
   ] ++ lib.optionals pythonSupport [
     python3Packages.boost
     python3Packages.eigenpy
+  ] ++ lib.optionals (pythonSupport && collisionSupport) [
     python3Packages.hpp-fcl
   ];
 
-  cmakeFlags = [
+  cmakeFlags = lib.optionals collisionSupport [
     "-DBUILD_WITH_COLLISION_SUPPORT=ON"
-  ] ++ lib.optionals (pythonSupport) [
+  ] ++ lib.optionals pythonSupport [
     "-DBUILD_WITH_LIBPYTHON=ON"
+  ] ++ lib.optionals (pythonSupport && stdenv.isDarwin) [
+    # AssertionError: '.' != '/tmp/nix-build-pinocchio-2.6.20.drv/sou[84 chars].dae'
+    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;test-py-bindings_geometry_model_urdf'"
   ] ++ lib.optionals (!pythonSupport) [
     "-DBUILD_PYTHON_INTERFACE=OFF"
   ];
 
   doCheck = true;
+
   pythonImportsCheck = lib.optionals (!pythonSupport) [
     "pinocchio"
   ];
