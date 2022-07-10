From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] aspino: fix build on x86_64-darwin
Date: Sun, 10 Jul 2022 04:54:19 +0000
Message-ID: <180931.patch.dca10278a3a2@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931/commits/dca10278a3a2c7b46e6198896beccabcedb56181
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/aspino/default.nix  |  8 ++++++--
 .../science/logic/aspino/pointer-comparison.patch   | 13 +++++++++++++
 pkgs/top-level/all-packages.nix                     |  2 +-
 3 files changed, 20 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/science/logic/aspino/pointer-comparison.patch

diff --git a/pkgs/applications/science/logic/aspino/default.nix b/pkgs/applications/science/logic/aspino/default.nix
index a9e39b3daf33..cacf76e65ac7 100644
--- a/pkgs/applications/science/logic/aspino/default.nix
+++ b/pkgs/applications/science/logic/aspino/default.nix
@@ -20,6 +20,12 @@ stdenv.mkDerivation {
 
   buildInputs = [ zlib boost ];
 
+  patches = [
+    # Fixes the following error when built with Clang:
+    # error: ordered comparison between pointer and zero ('unsigned int *' and 'int')
+    ./pointer-comparison.patch
+  ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace "GCC = g++" "GCC = c++"
@@ -47,7 +53,5 @@ stdenv.mkDerivation {
     homepage = "https://alviano.net/software/maxino/";
     # See pkgs/applications/science/logic/glucose/default.nix
     badPlatforms = [ "aarch64-linux" ];
-    # src/MaxSatSolver.cc:280:62: error: ordered comparison between pointer and zero ('unsigned int *' and 'int')
-    broken = (stdenv.isDarwin && stdenv.isx86_64); # broken since 2019-05-07 on hydra
   };
 }
diff --git a/pkgs/applications/science/logic/aspino/pointer-comparison.patch b/pkgs/applications/science/logic/aspino/pointer-comparison.patch
new file mode 100644
index 000000000000..8ea91ac28465
--- /dev/null
+++ b/pkgs/applications/science/logic/aspino/pointer-comparison.patch
@@ -0,0 +1,13 @@
+diff --git a/src/MaxSatSolver.cc b/src/MaxSatSolver.cc
+index 9e32dac..261032d 100644
+--- a/src/MaxSatSolver.cc
++++ b/src/MaxSatSolver.cc
+@@ -277,7 +277,7 @@ void MaxSatSolver::bce() {
+                 else {
+                     for(int j = 0; j < softLiterals.size(); j++) {
+                         if(var(softLiterals[j]) == i) {
+-                            if(occ[i][sign(softLiterals[j])] > 0) {
++                            if(occ[i][sign(softLiterals[j])] > (unsigned int *)0) {
+ //                                cout << "Pure literal: " << mkLit(i, occ[i][1].size() == 0) << endl;
+                                 addClause(mkLit(i, occ[i][1].size() == 0));
+                                 weights[i] = 0;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df744395b418..b99da4386c80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33735,7 +33735,7 @@ with pkgs;
   alt-ergo = callPackage ../applications/science/logic/alt-ergo {};
 
   aspino = callPackage ../applications/science/logic/aspino {
-    stdenv = gcc10StdenvCompat;
+    stdenv = darwin.apple_sdk_11_0.gcc10StdenvCompat;
   };
 
   beluga = callPackage ../applications/science/logic/beluga {};
