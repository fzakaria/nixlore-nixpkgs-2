From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cvc4: Enable symfpu dependency
Date: Fri, 09 Dec 2022 20:05:15 +0000
Message-ID: <205367.patch.30f3b60e4d0b@nixpkgs.nixlore.dev>
In-Reply-To: <205367@nixpkgs.nixlore.dev>
References: <205367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205367/commits/30f3b60e4d0be80c5f3887c2271ecbe0285efdf6
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cvc4/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/cvc4/default.nix b/pkgs/applications/science/logic/cvc4/default.nix
index 0951ccc17f7c..04682b7b8afc 100644
--- a/pkgs/applications/science/logic/cvc4/default.nix
+++ b/pkgs/applications/science/logic/cvc4/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, cln, gmp, git, swig, pkg-config
-, readline, libantlr3c, boost, jdk, python3, antlr3_4
+, readline, libantlr3c, boost, jdk, python3, antlr3_4, symfpu
 }:
 
 stdenv.mkDerivation rec {
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config cmake ];
   buildInputs = [ gmp git python3.pkgs.toml readline swig libantlr3c antlr3_4 boost jdk python3 ]
     ++ lib.optionals (!stdenv.isDarwin) [ cln ];
+  propagatedBuildInputs = [ symfpu ];
 
   prePatch = ''
     patch -p1 -i ${./minisat-fenv.patch} -d src/prop/minisat
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_SWIG_BINDINGS_PYTHON=ON"
     "-DENABLE_GPL=ON"
     "-DUSE_READLINE=ON"
+    "-DUSE_SYMFPU=ON"
   ] ++  lib.optionals (!stdenv.isDarwin) [
     "-DUSE_CLN=ON"
   ];
