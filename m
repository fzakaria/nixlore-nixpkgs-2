From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.geojson: 2.5.0 -> 3.0.0
Date: Sat, 04 Feb 2023 11:57:37 +0000
Message-ID: <214533.patch.74cf7d4644ef@nixpkgs.nixlore.dev>
In-Reply-To: <214533@nixpkgs.nixlore.dev>
References: <214533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214533/commits/74cf7d4644ef23fba6d8d7971f7c82e12c4c1c19
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jazzband/geojson/blob/3.0.0/CHANGELOG.rst#300-2022-01-26
---
 .../python-modules/geojson/default.nix        | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
index 4a733fe3500d..7884ec451935 100644
--- a/pkgs/development/python-modules/geojson/default.nix
+++ b/pkgs/development/python-modules/geojson/default.nix
@@ -1,21 +1,34 @@
-{ lib, buildPythonPackage, fetchPypi, glibcLocales }:
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, fetchpatch
+}:
 
 buildPythonPackage rec {
   pname = "geojson";
-  version = "2.5.0";
+  version = "3.0.0";
 
-  format = "wheel";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version format;
-    sha256 = "1filqm050ixy53kdv81bd4n80vjvfapnmzizy7jg8a6pilv17gfc";
+    inherit pname version;
+    sha256 = "sha256-6h34JGvesrvyDQdWcgkRiTQU+c7kazNqHogtLNYM+6E=";
   };
 
-  LC_ALL = "en_US.UTF-8";
-  nativeCheckInputs = [ glibcLocales ];
+  patches = [
+    # Support for Python 3.11 patch versions
+    # https://github.com/jazzband/geojson/pull/198
+    (fetchpatch {
+      url = "https://github.com/jazzband/geojson/commit/3b1698a92c6d62b160bd566511fcd7834e3f0537.patch";
+      sha256 = "sha256-xSSWq2zvk9LYGkZ6+r2yvqHWBYm17oAFHr+EGLer5fU=";
+    })
+  ];
+
+  pythonImportsCheck = [ "geojson" ];
 
   meta = {
-    homepage = "https://github.com/frewsxcv/python-geojson";
+    homepage = "https://github.com/jazzband/geojson";
     description = "Python bindings and utilities for GeoJSON";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ oxzi ];
