From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.widgetsnbextension: 3.6.1 -> 4.0.2
Date: Sun, 28 Aug 2022 13:51:43 +0000
Message-ID: <188637.patch.3a5b316cec31@nixpkgs.nixlore.dev>
In-Reply-To: <188637@nixpkgs.nixlore.dev>
References: <188637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188637/commits/3a5b316cec316dc1c28aed15e994a76e31ebf208
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/widgetsnbextension/default.nix  | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/widgetsnbextension/default.nix b/pkgs/development/python-modules/widgetsnbextension/default.nix
index 7609eb376f1c..fc58bba20ae8 100644
--- a/pkgs/development/python-modules/widgetsnbextension/default.nix
+++ b/pkgs/development/python-modules/widgetsnbextension/default.nix
@@ -1,25 +1,23 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, notebook
 , ipywidgets
+, jupyter-packaging
 }:
 
 buildPythonPackage rec {
   pname = "widgetsnbextension";
-  version = "3.6.1";
+  version = "4.0.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nISuZMKJPHy+Lqr8dQUiGnlcJ9aJOEVANKxIcxmnWxA=";
+    hash = "sha256-B/DoWC+SCyQxbO8WSQ8a60mPLIddSJgFQOXF2/D/Xi0=";
   };
 
-  # setup.py claims to require notebook, but the source doesn't have any imports
-  # in it.
-  postPatch = ''
-    substituteInPlace setup.py --replace "'notebook>=4.4.1'," ""
-  '';
+  nativeBuildInputs = [
+    jupyter-packaging
+  ];
 
   propagatedBuildInputs = [ ];
 
