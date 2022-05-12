From: "Faye Duxovni" <fayed@matrix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Backport emscripten-core/emscripten#16986 to fix emscriptenPackages.libxml2 build
Date: Thu, 12 May 2022 19:10:19 +0000
Message-ID: <172741.patch.7126c1ef2c63@nixpkgs.nixlore.dev>
In-Reply-To: <172741@nixpkgs.nixlore.dev>
References: <172741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172741/commits/7126c1ef2c633caf0e7366b59bdfa80fad1412a4
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 44d003433f58..1a72da2c499e 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -3,6 +3,7 @@
 , llvmPackages
 , symlinkJoin, makeWrapper, substituteAll
 , mkYarnModules
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -38,6 +39,10 @@ stdenv.mkDerivation rec {
       src = ./0001-emulate-clang-sysroot-include-logic.patch;
       resourceDir = "${llvmEnv}/lib/clang/${llvmPackages.release_version}/";
     })
+    (fetchpatch {
+      url = "https://github.com/emscripten-core/emscripten/pull/16986.patch";
+      sha256 = "0wbnvdy6gyizmrvqwbdz9k2cs9cmni49iqn1hggsfcnkwn2qlddp";
+    })
   ];
 
   buildPhase = ''
