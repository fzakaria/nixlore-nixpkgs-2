From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jupyterlab-pygments: 0.1.2 -> 0.2.2
Date: Thu, 02 Feb 2023 17:35:00 +0000
Message-ID: <214222.patch.8728da739a2c@nixpkgs.nixlore.dev>
In-Reply-To: <214222@nixpkgs.nixlore.dev>
References: <214222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214222/commits/8728da739a2c5d547d24394f64d5881d3dcf429f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyterlab-pygments/default.nix           | 35 ++++++++++++-------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-pygments/default.nix b/pkgs/development/python-modules/jupyterlab-pygments/default.nix
index 3d6b9fa93350..01fbab154816 100644
--- a/pkgs/development/python-modules/jupyterlab-pygments/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-pygments/default.nix
@@ -1,22 +1,33 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pygments }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, jupyter-packaging
+, jupyterlab
+, pygments
+ }:
 
 buildPythonPackage rec {
-  pname = "jupyterlab_pygments";
-  version = "0.1.2";
+  pname = "jupyterlab-pygments";
+  version = "0.2.2";
+  format = "pyproject";
 
-  src = fetchFromGitHub {
-    owner = "jupyterlab";
-    repo = pname;
-    rev = version;
-    sha256 = "02lv63qalw4x6xs70n2w2p3c2cnhk91sr961wlbi77xs0g8fcman";
+  # requires yarn to build
+  src = fetchPypi {
+    pname = "jupyterlab_pygments";
+    inherit version;
+    hash = "sha256-dAXX/eYIGdkFqfqM6J5M2DDjGM2tIqADD3qQHacFWF0=";
   };
 
-  # no tests exist on upstream repo
-  doCheck = false;
+  nativeBuildInputs = [
+    jupyter-packaging
+    pygments
+  ];
 
-  propagatedBuildInputs = [ pygments ];
+  doCheck = false; # no tests
 
-  pythonImportsCheck = [ "jupyterlab_pygments" ];
+  pythonImportsCheck = [
+    "jupyterlab_pygments"
+  ];
 
   meta = with lib; {
     description = "Jupyterlab syntax coloring theme for pygments";
