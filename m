From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] julia_16: remove `lib.foobar` usage since we have `with lib;`
Date: Tue, 30 Mar 2021 02:03:58 +0000
Message-ID: <118000.patch.abab19894beb@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000/commits/abab19894beb6cef232c4f0116c513ffe8f1ad4e
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.6.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
index 7670702da1c1..789119782047 100644
--- a/pkgs/development/compilers/julia/1.6.nix
+++ b/pkgs/development/compilers/julia/1.6.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   buildInputs = [ blas lapack libunwind utf8proc ]
-    ++ lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ];
+    ++ optionals stdenv.isDarwin [ CoreServices ApplicationServices ];
 
   nativeBuildInputs = [ cmake curl gfortran m4 makeWrapper patchelf perl python3 which ];
 
@@ -156,8 +156,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "High-level performance-oriented dynamical language for technical computing";
     homepage = "https://julialang.org/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ raskin rob garrison ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ raskin rob garrison ];
     platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
     broken = stdenv.isi686;
   };
