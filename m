From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] opensubdiv: fix improper prefix usage
Date: Sun, 06 Aug 2023 07:30:53 +0000
Message-ID: <247474.patch.34ccd34deb41@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474/commits/34ccd34deb4125cc29137c4d3e456e8c91f76cc2
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opensubdiv/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
index 4cd398e6394a..66275c40f001 100644
--- a/pkgs/development/libraries/opensubdiv/default.nix
+++ b/pkgs/development/libraries/opensubdiv/default.nix
@@ -1,4 +1,5 @@
-{ config, lib, stdenv, fetchFromGitHub, cmake, pkg-config, xorg, libGLU
+{ config, lib, stdenv, fetchFromGitHub, fetchpatch
+, cmake, pkg-config, xorg, libGLU
 , libGL, glew, ocl-icd, python3
 , cudaSupport ? config.cudaSupport, cudatoolkit
   # For visibility mostly. The whole approach to cuda architectures and capabilities
@@ -19,6 +20,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-pYD2HxAszE9Ux1xsSJ7s2R13U8ct5tDo3ZP7H0+F9Rc=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/PixarAnimationStudios/OpenSubdiv/pull/1315/commits/19b2bac39aa075fe231259e519d13aed6ee373bf.patch";
+      hash = "sha256-euNPhYi8JA0OxEveTb0fou5VO/Guz9WeIMO3AZ6pNvE=";
+    })
+  ];
+
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [ cmake pkg-config ];
