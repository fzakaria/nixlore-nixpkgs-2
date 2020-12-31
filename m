From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdot: unbreak build
Date: Thu, 31 Dec 2020 04:45:56 +0000
Message-ID: <108020.patch.91d551f73ece@nixpkgs.nixlore.dev>
In-Reply-To: <108020@nixpkgs.nixlore.dev>
References: <108020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108020/commits/91d551f73ece214d027b608401d6686ebaff54d5
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xdot/default.nix            | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
index e8b95e5d09cc..e30f110db778 100644
--- a/pkgs/development/python-modules/xdot/default.nix
+++ b/pkgs/development/python-modules/xdot/default.nix
@@ -1,19 +1,25 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k
-, wrapGAppsHook, gobject-introspection, pygobject3, graphviz, gtk3 }:
+{ lib, buildPythonPackage, fetchFromGitHub, isPy3k
+, wrapGAppsHook, gobject-introspection, pygobject3, graphviz, gtk3
+, numpy, pytestCheckHook }:
 
 buildPythonPackage rec {
   pname = "xdot";
   version = "1.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "3df91e6c671869bd2a6b2a8883fa3476dbe2ba763bd2a7646cf848a9eba71b70";
+  src = fetchFromGitHub {
+    owner = "jrfonseca";
+    repo = "xdot.py";
+    rev = version;
+    sha256 = "0lignsx7yr2pq92q8dgyim7d3xlmmwq1l16waz3qj4p6g2yh8023";
   };
 
   disabled = !isPy3k;
 
   nativeBuildInputs = [ wrapGAppsHook ];
-  propagatedBuildInputs = [ gobject-introspection pygobject3 graphviz gtk3 ];
+  propagatedBuildInputs = [ numpy gobject-introspection pygobject3 graphviz gtk3 ];
+  checkPhase = ''
+    python ./test.py;
+  '';
 
   meta = with lib; {
     description = "An interactive viewer for graphs written in Graphviz's dot";
