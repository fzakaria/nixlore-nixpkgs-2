From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxygen: 1.8.20 -> 1.9.1
Date: Fri, 26 Mar 2021 20:54:43 +0000
Message-ID: <117725.patch.0ee3f3d3e5f1@nixpkgs.nixlore.dev>
In-Reply-To: <117725@nixpkgs.nixlore.dev>
References: <117725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117725/commits/0ee3f3d3e5f1294d21be895566040dd2fe287f02
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the cmake files are not parallel safe (even on the current
version), so this also disables parallel building.
---
 pkgs/development/tools/documentation/doxygen/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
index a4a70dabd69d..069276896d45 100644
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ b/pkgs/development/tools/documentation/doxygen/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "doxygen";
-  version = "1.8.20";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "doxygen";
     repo = "doxygen";
     rev = "Release_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "17chvi3i80rj4750smpizf562xjzd2xcv5rfyh997pyvc1zbq5rh";
+    sha256 = "0z5wj6plax78a3sshsq1rfjfn1fhq8dnnbpvdk3yv92198bg53xi";
   };
 
   nativeBuildInputs = [
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
     ++ lib.optional stdenv.isSunOS libiconv
     ++ lib.optionals stdenv.isDarwin [ CoreServices libiconv ];
 
+
+  # Last verified as of v1.9.1 that this will race on codegen.
+  enableParallelBuild = false;
+
   cmakeFlags =
     [ "-DICONV_INCLUDE_DIR=${libiconv}/include" ] ++
     lib.optional (qt5 != null) "-Dbuild_wizard=YES";
@@ -35,6 +39,7 @@ stdenv.mkDerivation rec {
   meta = {
     license = lib.licenses.gpl2Plus;
     homepage = "http://doxygen.nl/";
+    changelog = "https://www.doxygen.nl/manual/changelog.html";
     description = "Source code documentation generator tool";
 
     longDescription = ''
