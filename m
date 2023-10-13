From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sov: 0.73 -> 0.92b
Date: Fri, 13 Oct 2023 02:25:59 +0000
Message-ID: <260803.patch.c3b9bbf2d0c0@nixpkgs.nixlore.dev>
In-Reply-To: <260803@nixpkgs.nixlore.dev>
References: <260803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260803/commits/c3b9bbf2d0c0755b5987a6ede34c630f7783e833
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/sov/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
index 6f9ad5f829de..a5f3e66828b3 100644
--- a/pkgs/tools/wayland/sov/default.nix
+++ b/pkgs/tools/wayland/sov/default.nix
@@ -6,25 +6,23 @@
 , pkg-config
 , wayland-scanner
 , freetype
+, libglvnd
+, libxkbcommon
 , wayland
 , wayland-protocols
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sov";
-  version = "0.73";
+  version = "0.92b";
 
   src = fetchFromGitHub {
     owner = "milgra";
     repo = "sov";
     rev = finalAttrs.version;
-    sha256 = "sha256-cjbTSvW1fCPl2wZ848XrUPU0bDQ4oXy+D8GqyBMaTwQ=";
+    hash = "sha256-1L5D0pzcXbkz3VS7VB6ID8BJEbGeNxjo3xCr71CGcIo=";
   };
 
-  postPatch = ''
-    substituteInPlace src/sov/main.c --replace '/usr' $out
-  '';
-
   strictDeps = true;
   nativeBuildInputs = [
     meson
@@ -34,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     freetype
+    libglvnd
+    libxkbcommon
     wayland
     wayland-protocols
   ];
