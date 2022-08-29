From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.ipywidgets: 7.7.1 -> 8.0.0
Date: Mon, 29 Aug 2022 04:52:13 +0000
Message-ID: <188762.patch.8e55ee1bb8f7@nixpkgs.nixlore.dev>
In-Reply-To: <188762@nixpkgs.nixlore.dev>
References: <188762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188762/commits/8e55ee1bb8f7af4d07e5964da09c61e21b5a0d4c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipywidgets/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ipywidgets/default.nix b/pkgs/development/python-modules/ipywidgets/default.nix
index 62737e74785a..7c9ce676969b 100644
--- a/pkgs/development/python-modules/ipywidgets/default.nix
+++ b/pkgs/development/python-modules/ipywidgets/default.nix
@@ -8,16 +8,17 @@
 , pytestCheckHook
 , traitlets
 , widgetsnbextension
+, pytz
 }:
 
 buildPythonPackage rec {
   pname = "ipywidgets";
-  version = "7.7.1";
+  version = "8.0.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Xy+ht6+uGvMsiAiMmCitl43pPd2jk9ftQU5VP+6T3Ks=";
+    hash = "sha256-cpXT8K2/6VR5oqMyi/Py4CfyWy4aWUSR4Fo9UZ3S5nM=";
   };
 
   propagatedBuildInputs = [
@@ -29,7 +30,10 @@ buildPythonPackage rec {
     widgetsnbextension
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  checkInputs = [
+    pytestCheckHook
+    pytz
+  ];
 
   meta = {
     description = "IPython HTML widgets for Jupyter";
