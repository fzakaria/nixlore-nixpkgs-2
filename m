From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] try
Date: Sat, 03 Sep 2022 09:27:54 +0000
Message-ID: <189568.patch.fd03dbbd6ae2@nixpkgs.nixlore.dev>
In-Reply-To: <189568@nixpkgs.nixlore.dev>
References: <189568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189568/commits/fd03dbbd6ae2d07933f9b8764856242ff39cd3a0
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index fb76025e5d44..a48e479eab71 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -5,7 +5,7 @@
 , cmake
 , gtest
 , spdlog
-, CoreServices
+, Security
 }:
 
 llvmPackages.stdenv.mkDerivation rec {
@@ -25,7 +25,7 @@ llvmPackages.stdenv.mkDerivation rec {
       spdlog
       llvmPackages.llvm
     ]
-    ++ lib.optionals llvmPackages.stdenv.isDarwin [ CoreServices ];
+    ++ lib.optionals llvmPackages.stdenv.isDarwin [ Security ];
 
   nativeBuildInputs = [ cmake llvmPackages.lld ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d18bac28fc4..84663437ec0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11999,7 +11999,7 @@ with pkgs;
 
   wasmedge = callPackage ../development/tools/wasmedge {
     llvmPackages = llvmPackages_12;
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
+    inherit (darwin.apple_sdk.frameworks) Security;
   };
 
   welkin = callPackage ../tools/graphics/welkin {};
