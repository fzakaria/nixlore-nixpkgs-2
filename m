From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] julia: Add configurePhase
Date: Fri, 30 Dec 2022 17:02:14 +0000
Message-ID: <208379.patch.4140d8261bb6@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/4140d8261bb6c56b98b287603059d1c2a83206b9
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/julia/build-julia-package.nix          | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
index 3f9efb9e2677..78870ddf4006 100644
--- a/pkgs/development/compilers/julia/build-julia-package.nix
+++ b/pkgs/development/compilers/julia/build-julia-package.nix
@@ -7,6 +7,7 @@
 , computeJuliaDepotPath
 , computeJuliaLoadPath
 , computeJuliaArtifacts
+, xvfb-run
 }:
 
 # Build an individual package
@@ -85,8 +86,6 @@ in stdenv.mkDerivation ({
 
   inherit dontPatch patches patchPhase;
 
-  dontConfigure = true;
-
   enableParallelBuilding = enableParallelBuilding;
 
   requiredJuliaPackages = requiredJuliaPackages';
@@ -106,6 +105,15 @@ in stdenv.mkDerivation ({
     sourceRoot=$PWD
   '';
 
+  # Set NIX_JULIA_PRECMD to the currntly only known command needed so
+  # as to maximize the number of packages that compile without extra
+  # configuration (see https://github.com/JuliaGraphics/Gtk.jl/issues/346)
+  configurePhase = ''
+    runHook preConfigure
+    export NIX_JULIA_PRECMD=${xvfb-run}/bin/xvfb-run
+    runHook postConfigure
+  '';
+
   # Julia installs compiled cache in the first path in DEPOT_PATH.
   # Packages are pre-complied when imported.
   buildPhase = if isJuliaArtifact then ''
