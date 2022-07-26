From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencl-headers: 2021.06.30 -> 2022.05.18
Date: Tue, 26 Jul 2022 03:41:42 +0000
Message-ID: <182909.patch.f0163650edcc@nixpkgs.nixlore.dev>
In-Reply-To: <182909@nixpkgs.nixlore.dev>
References: <182909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182909/commits/f0163650edcc12d456d662310b329e5b70a3e47d
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the new CMake-based installer, which installs the headers and CMake
config files.
---
 .../libraries/opencl-headers/default.nix      | 29 ++++++++++++++-----
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/opencl-headers/default.nix b/pkgs/development/libraries/opencl-headers/default.nix
index 879a916d3ea6..bac535c4ea6e 100644
--- a/pkgs/development/libraries/opencl-headers/default.nix
+++ b/pkgs/development/libraries/opencl-headers/default.nix
@@ -1,21 +1,36 @@
-{ lib, stdenv, fetchFromGitHub
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake
 }:
 
 stdenv.mkDerivation rec {
   pname = "opencl-headers";
-  version = "2021.06.30";
+  version = "2022.05.18";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-Headers";
     rev = "v${version}";
-    sha256 = "sha256-MdKC48f1zhVAcHrqzrgT9iaYrHXurV8vDt+GnDroO9s=";
+    hash = "sha256-A2MKU1ppfCKroN4qKGKN9XJvkcGZJy+Kn8FvxceQv7o=";
   };
 
-  installPhase = ''
-    mkdir -p $out/include/CL
-    cp CL/* $out/include/CL
-  '';
+  nativeBuildInputs = [ cmake ];
+
+  patches = [
+    # Fix CMake-based install on Darwin
+    # https://github.com/KhronosGroup/OpenCL-Headers/pull/203
+    (fetchpatch {
+      url = "https://github.com/KhronosGroup/OpenCL-Headers/commit/7bdd9509899ef9558a71a795b5daa6f6811a165d.patch";
+      hash = "sha256-NshYHAJlPWLWnfilgb6KNDerHO3bEiIajTSLkw6Ipl8=";
+    })
+    (fetchpatch {
+      url = "https://github.com/KhronosGroup/OpenCL-Headers/commit/0fbd141e2c18595d5a57590565354c795b9eb8c2.patch";
+      hash = "sha256-dPdnTwC0qvsiuHlZSgqb/oyPd1HvvSi5iRRQ/eETV4I=";
+    })
+  ];
+
+  cmakeFlags = [
+    "-DOPENCL_HEADERS_BUILD_TESTING=OFF"
+    "-DOPENCL_HEADERS_BUILD_CXX_TESTS=OFF"
+  ];
 
   meta = with lib; {
     description = "Khronos OpenCL headers version ${version}";
