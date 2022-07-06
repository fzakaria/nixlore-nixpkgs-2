From: "maj0e" <57637846+maj0e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cctz: fix static build
Date: Wed, 06 Jul 2022 08:08:40 +0000
Message-ID: <180325.patch.fee7c835876b@nixpkgs.nixlore.dev>
In-Reply-To: <180325@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325/commits/fee7c835876b8b899d8858cdfbf6b4ebbd5681fa
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install targets were "install_hdrs"
and "install_shared_lib". The later is obviously not
correct for a static build and was changed to
"install_lib" (corresponds to libcctz.a) for that case.
---
 pkgs/development/libraries/cctz/default.nix | 8 +++++---
 pkgs/top-level/all-packages.nix             | 4 +++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/cctz/default.nix b/pkgs/development/libraries/cctz/default.nix
index aff977edd912..f1c1a272b5f9 100644
--- a/pkgs/development/libraries/cctz/default.nix
+++ b/pkgs/development/libraries/cctz/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, darwin }:
+{ lib, stdenv, fetchFromGitHub, Foundation }:
 
 stdenv.mkDerivation rec {
   pname = "cctz";
@@ -13,9 +13,11 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Foundation;
+  buildInputs = lib.optional stdenv.isDarwin Foundation;
 
-  installTargets = [ "install_hdrs" "install_shared_lib" ];
+  installTargets = [ "install_hdrs" ]
+    ++ lib.optional (!stdenv.targetPlatform.isStatic) "install_shared_lib"
+    ++ lib.optional stdenv.targetPlatform.isStatic "install_lib";
 
   postInstall = lib.optionalString stdenv.isDarwin ''
     install_name_tool -id $out/lib/libcctz.so $out/lib/libcctz.so
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff4932dede77..95625f9dcccb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17107,7 +17107,9 @@ with pkgs;
 
   ccrtp = callPackage ../development/libraries/ccrtp { };
 
-  cctz = callPackage ../development/libraries/cctz { };
+  cctz = callPackage ../development/libraries/cctz {
+    inherit (darwin.apple_sdk.frameworks) Foundation;
+  };
 
   celt = callPackage ../development/libraries/celt {};
   celt_0_7 = callPackage ../development/libraries/celt/0.7.nix {};
