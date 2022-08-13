From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.n2g: init at 0.3.2
Date: Sat, 13 Aug 2022 09:45:34 +0000
Message-ID: <186417.patch.fb09c57f7792@nixpkgs.nixlore.dev>
In-Reply-To: <186417@nixpkgs.nixlore.dev>
References: <186417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186417/commits/fb09c57f7792ae643dff403541965dfb66f71bac
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/n2g/default.nix            | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/n2g/default.nix b/pkgs/development/python-modules/n2g/default.nix
index bb633562a0ec..4dc5003e8e1d 100644
--- a/pkgs/development/python-modules/n2g/default.nix
+++ b/pkgs/development/python-modules/n2g/default.nix
@@ -1,18 +1,32 @@
-{ lib, fetchPypi, buildPythonPackage }:
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, poetry
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "n2g";
   version = "0.3.2";
+  format = "pyproject";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0n1k83ww0pr4q6z0h7p8hvy21hcgb96jvgllfbwhvvyf37h3wlll";
+  src = fetchFromGitHub {
+    owner = "dmulyalin";
+    repo = "N2G";
+    rev = version;
+    sha256 = "sha256-Ur/P8hG0bvZx2AqWEvf1PwWLZRxJ8GduUjuFPIWS4NM=";
   };
 
+  propagatedBuildInputs = [ poetry ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "n2g" ];
+
   meta = with lib; {
-    description = "Ed25519 public-key signatures";
-    homepage = "https://github.com/warner/python-ed25519";
+    description = "Library to generate diagrams in yWorks graphml or drawio formats or JSON data compatible with 3d-force-graph JSON input";
+    homepage = "https://github.com/dmulyalin/N2G";
     license = licenses.mit;
-    maintainers = with maintainers; [ np ];
+    maintainers = with maintainers; [ onny ];
   };
 }
