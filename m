From: "Vincent Desjardins" <vdesjardins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasmedge: darwin support
Date: Tue, 27 Dec 2022 00:17:26 +0000
Message-ID: <207890.patch.52f06ae5b86a@nixpkgs.nixlore.dev>
In-Reply-To: <207890@nixpkgs.nixlore.dev>
References: <207890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207890/commits/52f06ae5b86a8ed801820bcb7a39344ec30b5007
X-GitHub-Login: vdesjardins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 13 +++++++++----
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index 58b4b89ad9aa..b5a4e23c686f 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -5,6 +5,9 @@
 , cmake
 , gtest
 , spdlog
+, Foundation
+, libxml2
+, libffi
 }:
 
 llvmPackages.stdenv.mkDerivation rec {
@@ -18,20 +21,22 @@ llvmPackages.stdenv.mkDerivation rec {
     sha256 = "sha256-P2Y2WK6G8aEK1Q4hjrS9X+2WbOfy4brclB/+SWP5LTM=";
   };
 
+  nativeBuildInputs = [ cmake llvmPackages.lld ];
+
   buildInputs = [
     boost
     spdlog
     llvmPackages.llvm
-  ];
-
-  nativeBuildInputs = [ cmake llvmPackages.lld ];
+    libxml2
+    libffi
+  ] ++ lib.optionals llvmPackages.stdenv.isDarwin [ Foundation ];
 
   checkInputs = [ gtest ];
 
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
     "-DWASMEDGE_BUILD_TESTS=OFF" # Tests are downloaded using git
-  ];
+  ] ++ lib.optional llvmPackages.stdenv.isDarwin "-DWASMEDGE_FORCE_DISABLE_LTO=ON";
 
   meta = with lib; {
     homepage = "https://wasmedge.org/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6246647a2c1d..2d96762e061f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12825,6 +12825,7 @@ with pkgs;
 
   wasmedge = callPackage ../development/tools/wasmedge {
     llvmPackages = llvmPackages_12;
+    inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
   welkin = callPackage ../tools/graphics/welkin {};
