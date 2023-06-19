From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Switched format of cudaPackages.backendStdenv
Date: Mon, 19 Jun 2023 16:47:50 +0000
Message-ID: <238622.patch.b20fb3651091@nixpkgs.nixlore.dev>
In-Reply-To: <238622@nixpkgs.nixlore.dev>
References: <238622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238622/commits/b20fb36510910dc7c0966060d3c3bafdb922720c
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Ainsworth <skainsworth@gmail.com>
---
 pkgs/test/cuda/cuda-samples/generic.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
index d032e579d138..02035f4b3721 100644
--- a/pkgs/test/cuda/cuda-samples/generic.nix
+++ b/pkgs/test/cuda/cuda-samples/generic.nix
@@ -10,9 +10,7 @@
 , glfw3
 , freeimage
 }:
-let
-  stdenv = cudaPackages.backendStdenv;
-in stdenv.mkDerivation rec {
+cudaPackages.backendStdenv.mkDerivation rec {
   pname = "cuda-samples";
   version = lib.versions.majorMinor cudatoolkit.version;
 
