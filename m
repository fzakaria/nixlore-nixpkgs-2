From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muparser: 2.2.3 -> 2.3.2
Date: Wed, 15 Dec 2021 23:39:20 +0000
Message-ID: <150912.patch.6b368bd3d632@nixpkgs.nixlore.dev>
In-Reply-To: <150912@nixpkgs.nixlore.dev>
References: <150912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150912/commits/6b368bd3d6327b4db82b1c3eeec84ff69ef63e27
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it fixed home page.

For clang stdenv we need to pull in openmp explicitly until #79818 is fixed.
---
 .../libraries/muparser/default.nix            | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/muparser/default.nix b/pkgs/development/libraries/muparser/default.nix
index f213f39c06d3..a3194948e44c 100644
--- a/pkgs/development/libraries/muparser/default.nix
+++ b/pkgs/development/libraries/muparser/default.nix
@@ -1,20 +1,30 @@
-{lib, stdenv, fetchurl, unzip, setfile}:
+{lib, stdenv, fetchFromGitHub, cmake, llvmPackages, setfile}:
 
 stdenv.mkDerivation rec {
   pname = "muparser";
-  version = "2.2.3";
-  url-version = lib.replaceChars ["."] ["_"] version;
+  version = "2.3.2";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/muparser/muparser_v${url-version}.zip";
-    sha256 = "00l92k231yb49wijzkspa2l58mapn6vh2dlxnlg0pawjjfv33s6z";
+  src = fetchFromGitHub {
+    owner = "beltoforion";
+    repo = "muparser";
+    rev = "v${version}";
+    sha256 = "1hprf7h34x9sd9c6jv8p7fbggrhjq3n8dsksmkax2g52addlljcf";
   };
 
-  nativeBuildInputs = [ unzip ];
-  buildInputs = lib.optionals stdenv.isDarwin [setfile];
+  postPatch = ''
+    # Build system expects relative paths in CMAKE_INSTALL_* variables.
+    # nixpkgs always passes absolute paths.
+    substituteInPlace muparser.pc.in --replace '=''${prefix}/@CMAKE_INSTALL_' '=@CMAKE_INSTALL_'
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs =
+    lib.optionals stdenv.isDarwin [setfile]
+    # TODO: This may mismatch the LLVM version in the stdenv, see #79818.
+    ++ lib.optionals stdenv.cc.isClang [llvmPackages.openmp];
 
   meta = {
-    homepage = "http://muparser.sourceforge.net";
+    homepage = "https://beltoforion.de/en/muparser/";
     description = "An extensible high performance math expression parser library written in C++";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
