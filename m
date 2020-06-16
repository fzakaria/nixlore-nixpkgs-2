From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbconvert: add missing dependency
Date: Tue, 16 Jun 2020 17:47:24 +0000
Message-ID: <90629.patch.2e8d454e1901@nixpkgs.nixlore.dev>
In-Reply-To: <90629@nixpkgs.nixlore.dev>
References: <90629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90629/commits/2e8d454e19017696e5bedbd90a49b1d68b06b7c2
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add 'packaging' to propagatedBuildInputs
---
 pkgs/development/python-modules/nbconvert/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index 49e4862999c7..e3b129af9ffe 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -8,6 +8,7 @@
 , bleach
 , mistune
 , jinja2
+, packaging
 , pygments
 , traitlets
 , testpath
@@ -33,8 +34,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     entrypoints bleach mistune jinja2 pygments traitlets testpath
-    jupyter_core nbformat ipykernel pandocfilters tornado jupyter_client
-    defusedxml
+    jupyter_core nbformat ipykernel packaging pandocfilters tornado
+    jupyter_client defusedxml
   ];
 
   # disable preprocessor tests for ipython 7
