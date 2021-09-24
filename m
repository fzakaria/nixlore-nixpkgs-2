From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 24 Sep 2021 02:00:37 +0000
Message-ID: <139268.patch.45a92bffbab9@nixpkgs.nixlore.dev>
In-Reply-To: <139268@nixpkgs.nixlore.dev>
References: <139268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139268/commits/45a92bffbab9aedba36fdb9bdae672ed237f7da8
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ceres-solver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ceres-solver/default.nix b/pkgs/development/libraries/ceres-solver/default.nix
index 3ae3ca353c87..f5c000f2271e 100644
--- a/pkgs/development/libraries/ceres-solver/default.nix
+++ b/pkgs/development/libraries/ceres-solver/default.nix
@@ -2,14 +2,12 @@
 , stdenv
 , fetchpatch
 , fetchurl
-
 , blas
 , cmake
 , eigen
 , gflags
 , glog
 , suitesparse
-
 , runTests ? false
 , enableStatic ? stdenv.hostPlatform.isStatic
 , withBlas ? true
@@ -42,7 +40,9 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ eigen glog ]
   ++ lib.optionals withBlas [ blas suitesparse ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}" ];
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
+  ];
 
   # The Basel BUILD file conflicts with the cmake build directory on
   # case-insensitive filesystems, eg. darwin.
