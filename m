From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.jupytext: relax build dependencies
Date: Tue, 22 Aug 2023 04:13:29 +0000
Message-ID: <250665.patch.2e80470a1122@nixpkgs.nixlore.dev>
In-Reply-To: <250665@nixpkgs.nixlore.dev>
References: <250665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250665/commits/2e80470a1122a2120be91013feba0ab1bfbef442
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupytext/default.nix        | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index d2111b1aecef4..030035f744cf4 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -14,7 +14,9 @@
 , pytestCheckHook
 , pythonOlder
 , pyyaml
+, setuptools
 , toml
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -31,9 +33,23 @@ buildPythonPackage rec {
     hash = "sha256-M4BoST18sf1C1lwhFkp4a0B3fc0VKerwuVEIfwkD7i0=";
   };
 
-  buildInputs = [
+  # Follow https://github.com/mwouts/jupytext/pull/1119 to see if the patch
+  # relaxing jupyter_packaging version can be cleaned up.
+  #
+  # Follow https://github.com/mwouts/jupytext/pull/1077 to see when the patch
+  # relaxing jupyterlab version can be cleaned up.
+  #
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'jupyter_packaging~=' 'jupyter_packaging>=' \
+      --replace 'jupyterlab>=3,<=4' 'jupyterlab>=3'
+  '';
+
+  nativeBuildInputs = [
     jupyter-packaging
     jupyterlab
+    setuptools
+    wheel
   ];
 
   propagatedBuildInputs = [
