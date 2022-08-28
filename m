From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.ipywidgets: 7.7.1 -> 8.0.0
Date: Sun, 28 Aug 2022 13:51:45 +0000
Message-ID: <188637.patch.d9a72217f885@nixpkgs.nixlore.dev>
In-Reply-To: <188637@nixpkgs.nixlore.dev>
References: <188637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188637/commits/d9a72217f885925925f4fc7a447ad3c2dca7df62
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
