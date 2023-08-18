From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.jupyter-client: update meta
Date: Fri, 18 Aug 2023 15:23:27 +0000
Message-ID: <249978.patch.f46de605e4f3@nixpkgs.nixlore.dev>
In-Reply-To: <249978@nixpkgs.nixlore.dev>
References: <249978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249978/commits/f46de605e4f38ab116c0de2193d376195e06da82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-client/default.nix        | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-client/default.nix b/pkgs/development/python-modules/jupyter-client/default.nix
index d4f9977011fa..27da52c530c6 100644
--- a/pkgs/development/python-modules/jupyter-client/default.nix
+++ b/pkgs/development/python-modules/jupyter-client/default.nix
@@ -10,6 +10,7 @@
 , tornado
 , traitlets
 , isPyPy
+, pythonOlder
 , py
 }:
 
@@ -18,6 +19,8 @@ buildPythonPackage rec {
   version = "8.3.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.6";
+
   src = fetchPypi {
     pname = "jupyter_client";
     inherit version;
@@ -41,10 +44,11 @@ buildPythonPackage rec {
   # Circular dependency with ipykernel
   doCheck = false;
 
-  meta = {
+  meta = with lib; {
     description = "Jupyter protocol implementation and client libraries";
-    homepage = "https://jupyter.org/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ fridh ];
+    homepage = "https://jupyter-client.readthedocs.io";
+    changelog = "https://github.com/jupyter/jupyter_client/blob/v${version}/CHANGELOG.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ fridh ];
   };
 }
