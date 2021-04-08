From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.ipywidgets: 7.5.1 -> 7.6.3
Date: Thu, 08 Apr 2021 16:09:27 +0000
Message-ID: <118825.patch.ecf9864cc311@nixpkgs.nixlore.dev>
In-Reply-To: <118825@nixpkgs.nixlore.dev>
References: <118825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118825/commits/ecf9864cc311a3858b0878471745eca558f8f881
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipywidgets/default.nix      | 6 ++++--
 .../python-modules/jupyterlab-widgets/default.nix           | 5 +++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ipywidgets/default.nix b/pkgs/development/python-modules/ipywidgets/default.nix
index 5f2b3299a024..0ae9ece194df 100644
--- a/pkgs/development/python-modules/ipywidgets/default.nix
+++ b/pkgs/development/python-modules/ipywidgets/default.nix
@@ -7,6 +7,7 @@
 , mock
 , ipython
 , ipykernel
+, jupyterlab-widgets
 , traitlets
 , notebook
 , widgetsnbextension
@@ -14,11 +15,11 @@
 
 buildPythonPackage rec {
   pname = "ipywidgets";
-  version = "7.5.1";
+  version = "7.6.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e945f6e02854a74994c596d9db83444a1850c01648f1574adf144fbbabe05c97";
+    sha256 = "1w217j8i53x14l7b05fk300k222zs9vkcjaa1rbrw3sk43k466lz";
   };
 
   # Tests are not distributed
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     ipython
     ipykernel
+    jupyterlab-widgets
     traitlets
     notebook
     widgetsnbextension
diff --git a/pkgs/development/python-modules/jupyterlab-widgets/default.nix b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
index a6b1497d757f..4ae310dc75c4 100644
--- a/pkgs/development/python-modules/jupyterlab-widgets/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
@@ -1,11 +1,12 @@
 { lib, buildPythonPackage, fetchPypi, jupyter-packaging }:
 
 buildPythonPackage rec {
-  pname = "jupyterlab_widgets";
+  pname = "jupyterlab-widgets";
   version = "1.0.0";
 
   src = fetchPypi {
-    inherit pname version;
+    inherit version;
+    pname = "jupyterlab_widgets";
     sha256 = "0y7vhhas3qndiypcpcfnhrj9n92v2w4hdc86nn620s9h9nl2j6jw";
   };
 
