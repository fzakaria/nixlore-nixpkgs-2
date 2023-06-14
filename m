From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] treewide: remove no longer required ZSTD_SYS_USE_PKG_CONFIG env
Date: Wed, 14 Jun 2023 23:33:34 +0000
Message-ID: <237849.patch.e9a8b09b8d92@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/e9a8b09b8d9276a29753e8dca40ce74f15ec3a72
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/oranda/default.nix                     | 4 ----
 pkgs/applications/version-management/git-cinnabar/default.nix | 2 --
 pkgs/development/tools/rust/cargo-about/default.nix           | 4 ----
 pkgs/development/tools/rust/cargo-deny/default.nix            | 4 ----
 pkgs/development/tools/rust/cargo-dist/default.nix            | 4 ----
 pkgs/games/jumpy/default.nix                                  | 4 ----
 pkgs/tools/nix/nix-init/default.nix                           | 1 -
 7 files changed, 23 deletions(-)

diff --git a/pkgs/applications/misc/oranda/default.nix b/pkgs/applications/misc/oranda/default.nix
index 9e83d243d71a..c4791e67bf62 100644
--- a/pkgs/applications/misc/oranda/default.nix
+++ b/pkgs/applications/misc/oranda/default.nix
@@ -43,10 +43,6 @@ rustPlatform.buildRustPackage rec {
     "--skip=build"
   ];
 
-  env = {
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
   meta = with lib; {
     description = "Generate beautiful landing pages for your developer tools";
     homepage = "https://github.com/axodotdev/oranda";
diff --git a/pkgs/applications/version-management/git-cinnabar/default.nix b/pkgs/applications/version-management/git-cinnabar/default.nix
index 64fa89f436ab..5406d36abcdb 100644
--- a/pkgs/applications/version-management/git-cinnabar/default.nix
+++ b/pkgs/applications/version-management/git-cinnabar/default.nix
@@ -26,8 +26,6 @@ stdenv.mkDerivation rec {
     sha256 = "GApYgE7AezKmcGWNY+dF1Yp1TZmEeUdq3CsjvMvo/Rw=";
   };
 
-  ZSTD_SYS_USE_PKG_CONFIG = true;
-
   enableParallelBuilding = true;
 
   installPhase = ''
diff --git a/pkgs/development/tools/rust/cargo-about/default.nix b/pkgs/development/tools/rust/cargo-about/default.nix
index cc30bfb24faa..b29a8e86cf15 100644
--- a/pkgs/development/tools/rust/cargo-about/default.nix
+++ b/pkgs/development/tools/rust/cargo-about/default.nix
@@ -26,10 +26,6 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.Security
   ];
 
-  env = {
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
   meta = with lib; {
     description = "Cargo plugin to generate list of all licenses for a crate";
     homepage = "https://github.com/EmbarkStudios/cargo-about";
diff --git a/pkgs/development/tools/rust/cargo-deny/default.nix b/pkgs/development/tools/rust/cargo-deny/default.nix
index 37f4967a8ab6..48cee6b7f710 100644
--- a/pkgs/development/tools/rust/cargo-deny/default.nix
+++ b/pkgs/development/tools/rust/cargo-deny/default.nix
@@ -38,10 +38,6 @@ rustPlatform.buildRustPackage rec {
 
   buildNoDefaultFeatures = true;
 
-  env = {
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
   # tests require internet access
   doCheck = false;
 
diff --git a/pkgs/development/tools/rust/cargo-dist/default.nix b/pkgs/development/tools/rust/cargo-dist/default.nix
index 50e9f240ba1d..3830d9d63718 100644
--- a/pkgs/development/tools/rust/cargo-dist/default.nix
+++ b/pkgs/development/tools/rust/cargo-dist/default.nix
@@ -32,10 +32,6 @@ rustPlatform.buildRustPackage rec {
     zstd
   ];
 
-  env = {
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
   nativeCheckInputs = lib.optionals stdenv.isDarwin [
     rustup
   ];
diff --git a/pkgs/games/jumpy/default.nix b/pkgs/games/jumpy/default.nix
index 8839c01085d6..74d543994fa4 100644
--- a/pkgs/games/jumpy/default.nix
+++ b/pkgs/games/jumpy/default.nix
@@ -63,10 +63,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoBuildFlags = [ "--bin" "jumpy" ];
 
-  env = {
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
   postInstall = ''
     mkdir $out/share
     cp -r assets $out/share
diff --git a/pkgs/tools/nix/nix-init/default.nix b/pkgs/tools/nix/nix-init/default.nix
index 503c83d4fe15..eb9e63887495 100644
--- a/pkgs/tools/nix/nix-init/default.nix
+++ b/pkgs/tools/nix/nix-init/default.nix
@@ -84,7 +84,6 @@ rustPlatform.buildRustPackage rec {
 
   env = {
     GEN_ARTIFACTS = "artifacts";
-    ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
   meta = with lib; {
