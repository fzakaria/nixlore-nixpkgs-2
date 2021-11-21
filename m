From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cernlib: binutils 2.37 fix
Date: Sun, 21 Nov 2021 15:25:47 +0000
Message-ID: <146874.patch.fb93af82cc08@nixpkgs.nixlore.dev>
In-Reply-To: <146874@nixpkgs.nixlore.dev>
References: <146874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146874/commits/fb93af82cc08df7b0641e26b524bd8e7b814087a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/cernlib/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/physics/cernlib/default.nix b/pkgs/development/libraries/physics/cernlib/default.nix
index 84657d726797..f953b663143d 100644
--- a/pkgs/development/libraries/physics/cernlib/default.nix
+++ b/pkgs/development/libraries/physics/cernlib/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
       --replace "# define MakeCmd gmake" "# define MakeCmd make"
     substituteInPlace 2006/src/config/lnxLib.rules \
       --replace "# lib" "// lib"
+    # binutils 2.37 fix
+    substituteInPlace 2006/src/config/Imake.tmpl --replace "clq" "cq"
   '';
 
   configurePhase = ''
@@ -39,12 +41,12 @@ stdenv.mkDerivation rec {
 
     cd $CERN_ROOT/build
     $CVSCOSRC/config/imake_boot
-    make bin/kuipc
-    make scripts/Makefile
+    make -j $NIX_BUILD_CORES bin/kuipc
+    make -j $NIX_BUILD_CORES scripts/Makefile
     pushd scripts
-    make install.bin
+    make -j $NIX_BUILD_CORES install.bin
     popd
-    make
+    make -j $NIX_BUILD_CORES
   '';
 
   installPhase = ''
