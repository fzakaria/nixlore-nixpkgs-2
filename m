From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: prevent vendoring of pybind11 dev headers
Date: Wed, 16 Aug 2023 10:21:57 +0000
Message-ID: <249506.patch.74fb905eb4f4@nixpkgs.nixlore.dev>
In-Reply-To: <249506@nixpkgs.nixlore.dev>
References: <249506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249506/commits/74fb905eb4f4a76d1e027e1a7b8b7daf4c7c10d0
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 912628bf9497..edf920001b5c 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -6,7 +6,7 @@
 
   # Native build inputs
   cmake, linkFarm, symlinkJoin, which, pybind11, removeReferencesTo,
-  pythonRelaxDepsHook,
+  pythonRelaxDepsHook, rsync,
 
   # Build inputs
   numactl,
@@ -285,6 +285,7 @@ in buildPythonPackage rec {
     pybind11
     pythonRelaxDepsHook
     removeReferencesTo
+    rsync
   ] ++ lib.optionals cudaSupport [ cudatoolkit_joined ]
     ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
 
@@ -358,7 +359,7 @@ in buildPythonPackage rec {
     find "$out/${python.sitePackages}/torch/include" "$out/${python.sitePackages}/torch/lib" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
 
     mkdir $dev
-    cp -r $out/${python.sitePackages}/torch/include $dev/include
+    rsync -av --exclude="pybind11" $out/${python.sitePackages}/torch/include/ $dev/include
     cp -r $out/${python.sitePackages}/torch/share $dev/share
 
     # Fix up library paths for split outputs
