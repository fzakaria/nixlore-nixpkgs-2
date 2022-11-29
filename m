From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.nbconvert: 7.2.5 -> 7.4.0
Date: Tue, 29 Nov 2022 16:34:16 +0000
Message-ID: <203626.patch.8b289ff0abad@nixpkgs.nixlore.dev>
In-Reply-To: <203626@nixpkgs.nixlore.dev>
References: <203626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203626/commits/8b289ff0abadd8cce77067a6ad8e0a868d28a4b0
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nbconvert/default.nix          | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index 54632a502573..16c4f5a7a8c2 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -25,15 +25,9 @@
 , traitlets
 }:
 
-let
-  # see https://github.com/jupyter/nbconvert/issues/1896
-  style-css = fetchurl {
-    url = "https://cdn.jupyter.org/notebook/5.4.0/style/style.min.css";
-    hash = "sha256-WGWmCfRDewRkvBIc1We2GQdOVAoFFaO4LyIvdk61HgE=";
-  };
-in buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "nbconvert";
-  version = "7.2.5";
+  version = "7.4.0";
 
   disabled = pythonOlder "3.7";
 
@@ -41,7 +35,7 @@ in buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-j9xE/X2UJNt/3G4eg0oC9rhiD/tlN2c4i+L56xb4QYQ=";
+    hash = "sha256-UbbHe1B7F3tz9nKduhVnbkLE6SvLAO3IzJgu5y59idc=";
   };
 
   # Add $out/share/jupyter to the list of paths that are used to search for
@@ -52,9 +46,6 @@ in buildPythonPackage rec {
 
   postPatch = ''
     substituteAllInPlace ./nbconvert/exporters/templateexporter.py
-
-    mkdir -p share/templates/classic/static
-    cp ${style-css} share/templates/classic/static/style.css
   '';
 
   nativeBuildInputs = [
