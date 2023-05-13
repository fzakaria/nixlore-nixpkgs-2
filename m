From: "Paul Dettorer Hervot" <dettorer@dettorer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.python-mapnik: use boost182 instead of the default
Date: Sat, 13 May 2023 20:34:01 +0000
Message-ID: <231735.patch.843f13924b0f@nixpkgs.nixlore.dev>
In-Reply-To: <231735@nixpkgs.nixlore.dev>
References: <231735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231735/commits/843f13924b0f891153602abf9d58d85a7d9c9d6f
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The import checks didn't pass because of a boost binding problem solved
by https://github.com/boostorg/python/pull/385.
---
 pkgs/development/python-modules/python-mapnik/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix                        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index b682c719c2e4..cc545b391aa4 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -8,7 +8,7 @@
 , pillow
 , pycairo
 , pkg-config
-, boost
+, boost182
 , cairo
 , harfbuzz
 , icu
@@ -60,7 +60,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     mapnik
-    boost
+    boost182
     cairo
     harfbuzz
     icu
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09bbff4034be..b404baf500a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9753,7 +9753,7 @@ self: super: with self; {
 
   python-mapnik = callPackage ../development/python-modules/python-mapnik rec {
     inherit (pkgs) pkg-config cairo icu libjpeg libpng libtiff libwebp proj zlib;
-    boost = pkgs.boost.override {
+    boost182 = pkgs.boost182.override {
       enablePython = true;
       inherit python;
     };
