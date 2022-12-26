From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.gaphas: add changelog to meta
Date: Mon, 26 Dec 2022 07:48:43 +0000
Message-ID: <207815.patch.b5f0db7d48c2@nixpkgs.nixlore.dev>
In-Reply-To: <207815@nixpkgs.nixlore.dev>
References: <207815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207815/commits/b5f0db7d48c2b66b9c11b8133c2c3bf731bb5da0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gaphas/default.nix          | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gaphas/default.nix b/pkgs/development/python-modules/gaphas/default.nix
index f0080b8b170f..7566ea814eec 100644
--- a/pkgs/development/python-modules/gaphas/default.nix
+++ b/pkgs/development/python-modules/gaphas/default.nix
@@ -13,20 +13,23 @@
 buildPythonPackage rec {
   pname = "gaphas";
   version = "3.9.2";
-  disabled = pythonOlder "3.7";
-
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-hw8aGjsrx6xWPbFybpss5EB3eg6tmxgkXpGiWguLKP4=";
+    hash = "sha256-hw8aGjsrx6xWPbFybpss5EB3eg6tmxgkXpGiWguLKP4=";
   };
 
   nativeBuildInputs = [
     poetry-core
   ];
 
-  buildInputs = [ gobject-introspection gtk3 ];
+  buildInputs = [
+    gobject-introspection
+    gtk3
+  ];
 
   propagatedBuildInputs = [
     pycairo
@@ -34,12 +37,15 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  pythonImportsCheck = [ "gaphas" ];
+  pythonImportsCheck = [
+    "gaphas"
+  ];
 
   meta = with lib; {
     description = "GTK+ based diagramming widget";
-    maintainers = with maintainers; [ wolfangaukang ];
     homepage = "https://github.com/gaphor/gaphas";
+    changelog = "https://github.com/gaphor/gaphas/releases/tag/${version}";
     license = licenses.asl20;
+    maintainers = with maintainers; [ wolfangaukang ];
   };
 }
