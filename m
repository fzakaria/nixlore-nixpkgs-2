From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pioneer: use vendored glew
Date: Sat, 12 Feb 2022 22:35:57 +0000
Message-ID: <159679.patch.ffe013c0a49a@nixpkgs.nixlore.dev>
In-Reply-To: <159679@nixpkgs.nixlore.dev>
References: <159679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159679/commits/ffe013c0a49afbf3c3be8ea373d00be6018214cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake failure when using glew from nixpkgs
---
 pkgs/games/pioneer/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/games/pioneer/default.nix b/pkgs/games/pioneer/default.nix
index 50f34fb08418..b70ef8c3dab6 100644
--- a/pkgs/games/pioneer/default.nix
+++ b/pkgs/games/pioneer/default.nix
@@ -6,7 +6,7 @@
 , assimp
 , curl
 , freetype
-, glew
+#, glew
 , libGL
 , libGLU
 , libpng
@@ -40,7 +40,6 @@ stdenv.mkDerivation rec {
     assimp
     curl
     freetype
-    glew
     libGL
     libGLU
     libpng
@@ -54,7 +53,6 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DPIONEER_DATA_DIR:PATH=${placeholder "out"}/share/pioneer/data"
-    "-DUSE_SYSTEM_LIBGLEW:BOOL=YES"
     "-DUSE_SYSTEM_LIBLUA:BOOL=YES"
   ];
 
