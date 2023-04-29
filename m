From: "Zaechus" <zaechus@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbdoom-3-bfg: 1.4.0 -> 1.5.0
Date: Sat, 29 Apr 2023 17:07:13 +0000
Message-ID: <228952.patch.c5eb25a2bbc7@nixpkgs.nixlore.dev>
In-Reply-To: <228952@nixpkgs.nixlore.dev>
References: <228952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228952/commits/c5eb25a2bbc76136881d34c9df4d92c7af384c92
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/rbdoom-3-bfg/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
index 99264a19e3c3..6fcfb84a689d 100644
--- a/pkgs/games/rbdoom-3-bfg/default.nix
+++ b/pkgs/games/rbdoom-3-bfg/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , directx-shader-compiler
 , libGLU
@@ -17,23 +16,20 @@
 
 stdenv.mkDerivation rec {
   pname = "rbdoom-3-bfg";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "RobertBeckebans";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-r/dvTirgFXdBJ+Gjl6zpHoGCTPoo0tRmOCV9oCdnltI=";
+    hash = "sha256-jO1+Evk17JUjvYl6QOVAn+pWwr/G8gWMae5CwMhgYZI=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    (fetchpatch {
-      name = "remove-jpeg_internals-define.patch";
-      url = "https://github.com/RobertBeckebans/RBDOOM-3-BFG/commit/de6ab9d31ffcd6eba26df69f8c77da38a0ab4722.diff";
-      hash = "sha256-3XbWmQtY/8a90IqDtN5TNT5EOa+i5mFOH+H9tuZqTmU=";
-    })
-  ];
+  postPatch = ''
+    substituteInPlace neo/extern/nvrhi/tools/shaderCompiler/CMakeLists.txt \
+      --replace "AppleClang" "Clang"
+  '';
 
   nativeBuildInputs = [
     cmake
