From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prismlauncher: 6.3 -> 7.0
Date: Sun, 11 Jun 2023 20:00:56 +0000
Message-ID: <237245.patch.edb77251bf9e@nixpkgs.nixlore.dev>
In-Reply-To: <237245@nixpkgs.nixlore.dev>
References: <237245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237245/commits/edb77251bf9ed9938ef942e518fcff3f13421867
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 420afc312dfe238057f00266c02a09de5f1481f0)
---
 pkgs/games/prismlauncher/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
index eb83de0d0b65..fe13242abc51 100644
--- a/pkgs/games/prismlauncher/default.nix
+++ b/pkgs/games/prismlauncher/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, cmark
 , ninja
 , jdk17
 , zlib
@@ -24,13 +25,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "prismlauncher-unwrapped";
-  version = "6.3";
+  version = "7.0";
 
   src = fetchFromGitHub {
     owner = "PrismLauncher";
     repo = "PrismLauncher";
     rev = version;
-    sha256 = "sha256-7tptHKWkbdxTn6VIPxXE1K3opKRiUW2zv9r6J05dcS8=";
+    sha256 = "sha256-jBBHWN/ERUVzJAyebN7eFCODZg1P7QYPOBPIM+bIbak=";
   };
 
   nativeBuildInputs = [ extra-cmake-modules cmake jdk17 ninja ];
@@ -40,12 +41,13 @@ stdenv.mkDerivation rec {
     quazip
     ghc_filesystem
     tomlplusplus
+    cmark
   ] ++ lib.optional gamemodeSupport gamemode;
 
   hardeningEnable = [ "pie" ];
 
   cmakeFlags = lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
-    ++ lib.optionals (lib.versionAtLeast qtbase.version "6") [ "-DLauncher_QT_VERSION_MAJOR=6" ];
+    ++ lib.optionals (lib.versionOlder qtbase.version "6") [ "-DLauncher_QT_VERSION_MAJOR=5" ];
 
   postUnpack = ''
     rm -rf source/libraries/libnbtplusplus
