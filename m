From: "Marc Jakobi" <mrcjkb89@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncnn: fix build
Date: Sat, 26 Nov 2022 13:39:19 +0000
Message-ID: <203067.patch.95ff06cd9088@nixpkgs.nixlore.dev>
In-Reply-To: <203067@nixpkgs.nixlore.dev>
References: <203067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203067/commits/95ff06cd9088e370910b57fc2fec6802b049dc7c
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncnn/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ncnn/default.nix b/pkgs/development/libraries/ncnn/default.nix
index 0b07fab8668c..41eb9a75fa47 100644
--- a/pkgs/development/libraries/ncnn/default.nix
+++ b/pkgs/development/libraries/ncnn/default.nix
@@ -16,8 +16,9 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Tencent";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-hZVeW3svuVpwQhQz67uqTPZ7B9pisLCwHhXB2zMLygo=";
+    rev = "b4ba207c18d3103d6df890c0e3a97b469b196b26";
+    sha256 = "0wTwBD1wfHb9ggCTYXV+Z4rGZKSB582GYCp9vNvOeQI=";
+    fetchSubmodules = true;
   };
 
   patches = [
@@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
     "-DNCNN_VULKAN=1"
     "-DNCNN_BUILD_EXAMPLES=0"
     "-DNCNN_BUILD_TOOLS=0"
-    "-DNCNN_SYSTEM_GLSLANG=1"
+    "-DNCNN_SYSTEM_GLSLANG=0"
     "-DNCNN_PYTHON=0" # Should be an attribute
 
     "-DGLSLANG_TARGET_DIR=${glslang}/lib/cmake"
