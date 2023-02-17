From: "0poss" <brnnrlxndr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Waiting for libtriton 1.0 to release python bindings
Date: Fri, 17 Feb 2023 11:39:09 +0000
Message-ID: <216783.patch.46e7da8193c2@nixpkgs.nixlore.dev>
In-Reply-To: <216783@nixpkgs.nixlore.dev>
References: <216783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216783/commits/46e7da8193c2d9be824d3e854aedef7f77886dfb
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtriton/default.nix | 14 +++++++-------
 pkgs/top-level/python-packages.nix               |  4 ----
 2 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/libtriton/default.nix b/pkgs/development/libraries/libtriton/default.nix
index 47e9ff030a8e..584d83b31652 100644
--- a/pkgs/development/libraries/libtriton/default.nix
+++ b/pkgs/development/libraries/libtriton/default.nix
@@ -26,17 +26,17 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DLLVM_INTERFACE=ON"
+    "-DPYTHON_BINDINGS=OFF"
   ];
 
-  installPhase = ''
-    mkdir $out/
-    cp src/libtriton/libtriton.so $out
-
-    mkdir -p $py/${python3.sitePackages}
-    cp src/libtriton/triton.so $py/${python3.sitePackages}
+  preConfigure = ''
+    cmakeFlagsArray=(
+      $cmakeFlagsArray
+      "-DCMAKE_INSTALL_PREFIX=$out"
+    )
   '';
 
-  outputs = [ "out" "py" ];
+  outputs = [ "out" ];
 
   meta = with lib; {
     description = "Triton is a dynamic binary analysis library. Build your own program analysis tools, automate your reverse engineering, perform software verification or just emulate code.";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b21c29cfb148..86e5938f5bab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12210,10 +12210,6 @@ self: super: with self; {
     inherit python;
   })).python;
 
-  libtriton = (toPythonModule (pkgs.libtriton.override {
-    python3 = python;
-  })).py;
-
   zadnegoale = callPackage ../development/python-modules/zadnegoale { };
 
   zake = callPackage ../development/python-modules/zake { };
