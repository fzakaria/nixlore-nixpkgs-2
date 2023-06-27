From: "William" <baduhai@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpostal: added optional libpostalWithData. Includes training data
Date: Tue, 27 Jun 2023 19:16:39 +0000
Message-ID: <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
In-Reply-To: <240179@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179/commits/95d91ecfa786f89e6ef494f86f5288b3c74f05a9
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libpostal/default.nix           | 41 ++++++++++++++++---
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libpostal/default.nix b/pkgs/development/libraries/libpostal/default.nix
index 30c7af9ccc56..5beb7b18234b 100644
--- a/pkgs/development/libraries/libpostal/default.nix
+++ b/pkgs/development/libraries/libpostal/default.nix
@@ -1,6 +1,37 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, withData ? false, fetchzip }:
+let
+  # languageClassifier, libpostalData and parser were not release for libpostal 1.1, using data from 1.0 instead.
+  languageClassifier = fetchzip {
+    url = "https://github.com/openvenues/libpostal/releases/download/v1.0.0/language_classifier.tar.gz";
+    sha256 = "sha256-/Gn931Nx4UDBaiFUgGqC/NJUIKQ5aZT/+OYSlcfXva8=";
+    stripRoot = false;
+  };
+
+  libpostalData = fetchzip {
+    url = "https://github.com/openvenues/libpostal/releases/download/v1.0.0/libpostal_data.tar.gz";
+    sha256 = "sha256-FpGCkkRhVzyr08YcO0/iixxw0RK+3Of0sv/DH3GbbME=";
+    stripRoot = false;
+  };
 
-stdenv.mkDerivation rec {
+  parser = fetchzip {
+    url = "https://github.com/openvenues/libpostal/releases/download/v1.0.0/parser.tar.gz";
+    sha256 = "sha256-OHETb3e0GtVS2b4DgklKDlrE/8gxF7XZ3FwmCTqZbqQ=";
+    stripRoot = false;
+  };
+
+  data = stdenv.mkDerivation {
+    name = "libpostal-data";
+    buildCommand = ''
+      mkdir -p $out/data/libpostal
+
+      ln -s ${languageClassifier}/language_classifier   $out/data/libpostal/languageClassifier
+      ln -s ${libpostalData}/transliteration            $out/data/libpostal/transliteration
+      ln -s ${libpostalData}/numex                      $out/data/libpostal/numex
+      ln -s ${libpostalData}/address_expansions         $out/data/libpostal/address_expansions
+      ln -s ${parser}/address_parser                    $out/data/libpostal/address_parser
+    '';
+  };
+in stdenv.mkDerivation rec {
   pname = "libpostal";
   version = "1.1";
 
@@ -13,9 +44,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  configureFlags = [
-    "--disable-data-download"
-  ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "--disable-sse2" ];
+  configureFlags = [ "--disable-data-download" ]
+    ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "--disable-sse2" ]
+    ++ lib.optionals withData [ "--datadir=${data}/data" ];
 
   meta = with lib; {
     description = "A C library for parsing/normalizing street addresses around the world. Powered by statistical NLP and open geo data";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5282d4968775..c2eb1d314a3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22733,6 +22733,7 @@ with pkgs;
   libpng12 = callPackage ../development/libraries/libpng/12.nix { };
 
   libpostal = callPackage ../development/libraries/libpostal { };
+  libpostalWithData = callPackage ../development/libraries/libpostal { withData = true; };
 
   libpaper = callPackage ../development/libraries/libpaper { };
 
