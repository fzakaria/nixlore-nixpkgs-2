From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] julia_16: Apply suggestions from code review
Date: Tue, 30 Mar 2021 02:03:57 +0000
Message-ID: <118000.patch.edc8ccc49896@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000/commits/edc8ccc4989695f36457182e8ceb5f4b59689612
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/julia/1.6.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
index a8b63e9b635e..7670702da1c1 100644
--- a/pkgs/development/compilers/julia/1.6.nix
+++ b/pkgs/development/compilers/julia/1.6.nix
@@ -55,10 +55,10 @@ stdenv.mkDerivation rec {
   dontUseCmakeConfigure = true;
   enableParallelBuilding = true;
 
-  buildInputs = [blas lapack libunwind utf8proc]
-                ++ lib.optionals stdenv.isDarwin [CoreServices ApplicationServices];
+  buildInputs = [ blas lapack libunwind utf8proc ]
+    ++ lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ];
 
-  nativeBuildInputs = [cmake curl gfortran m4 makeWrapper patchelf perl python3 which];
+  nativeBuildInputs = [ cmake curl gfortran m4 makeWrapper patchelf perl python3 which ];
 
   makeFlags =
     let
