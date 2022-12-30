From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] julia: update buildPhase to check for 'deps/build.jl` and add use of NIX_JULIA_PRECMD
Date: Fri, 30 Dec 2022 17:02:11 +0000
Message-ID: <208379.patch.88544887e3e4@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/88544887e3e434cab69d528b4489c14b90b9341d
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NIX_JULIA_PRECMD environment variable precedes the julia compiler
command and allows, for example, to make a frame buffer available to
packages that need it at build time by setting said variable to
"xvfb-run" (and add xvfb-run to the buildInputs).
---
 .../compilers/julia/build-julia-package.nix          | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
index 8200e1c68627..3f9efb9e2677 100644
--- a/pkgs/development/compilers/julia/build-julia-package.nix
+++ b/pkgs/development/compilers/julia/build-julia-package.nix
@@ -2,7 +2,6 @@
 , stdenv
 , config
 , patchelf
-, file
 , julia
 , computeRequiredJuliaPackages
 , computeJuliaDepotPath
@@ -59,7 +58,7 @@ let
 
   # Must use attrs.nativeBuildInputs before they are removed by the removeAttrs
   # below, or everything fails.
-  nativeBuildInputs' = [ julia file patchelf ] ++ nativeBuildInputs;
+  nativeBuildInputs' = [ julia patchelf ] ++ nativeBuildInputs;
 
   # This step is required because when
   # a = { test = [ "a" "b" ]; }; b = { test = [ "c" "d" ]; };
@@ -130,7 +129,14 @@ in stdenv.mkDerivation ({
         ln -s $path $out/share/julia/artifacts/$(basename $path);
     done
 
-    julia -e 'import ${attrs.pname}'
+    pushd $out/share/julia/packages/${attrs.pname}
+    if [[ -f ./deps/build.jl ]]; then
+      pushd deps
+      $NIX_JULIA_PRECMD julia -- build.jl
+      popd
+    fi
+    $NIX_JULIA_PRECMD julia -e 'import ${attrs.pname}'
+    popd
 
     # these may cause collisions
     rm -r $out/share/julia/logs || true
