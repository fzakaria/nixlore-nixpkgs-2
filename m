From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libplacebo: 4.208.0 -> 5.264.1
Date: Wed, 05 Apr 2023 09:02:44 +0000
Message-ID: <224795.patch.908d96fe1b95@nixpkgs.nixlore.dev>
In-Reply-To: <224795@nixpkgs.nixlore.dev>
References: <224795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224795/commits/908d96fe1b95d94778bee09bfe0132fd4c4f2396
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://code.videolan.org/videolan/libplacebo/-/compare/v4.208.0...v5.264.1

Changelog: https://code.videolan.org/videolan/libplacebo/-/tags/v5.264.1
---
 .../libraries/libplacebo/default.nix          | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
index 3b56ab079bb7..60a3f8989578 100644
--- a/pkgs/development/libraries/libplacebo/default.nix
+++ b/pkgs/development/libraries/libplacebo/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitLab
 , meson
 , ninja
@@ -8,40 +9,41 @@
 , vulkan-loader
 , shaderc
 , lcms2
-, libepoxy
 , libGL
 , xorg
 , libunwind
+, libdovi
 }:
 
 stdenv.mkDerivation rec {
   pname = "libplacebo";
-  version = "4.208.0";
+  version = "5.264.1";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = pname;
     rev = "v${version}";
-    sha256 = "161dp5781s74ca3gglaxlmchx7glyshf0wg43w98pl22n1jcm5qk";
+    hash = "sha256-YEefuEfJURi5/wswQKskA/J1UGzessQQkBpltJ0Spq8=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    python3Packages.mako
+    vulkan-headers
+    python3Packages.jinja2
+    python3Packages.glad2
   ];
 
   buildInputs = [
-    vulkan-headers
     vulkan-loader
     shaderc
     lcms2
-    libepoxy
     libGL
     xorg.libX11
     libunwind
+    libdovi
   ];
 
   mesonFlags = [
@@ -53,6 +55,11 @@ stdenv.mkDerivation rec {
     "-Dunwind=disabled" # libplacebo doesn’t build with `darwin.libunwind`
   ];
 
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace 'python_env.append' '#'
+  '';
+
   meta = with lib; {
     description = "Reusable library for GPU-accelerated video/image rendering primitives";
     longDescription = ''
