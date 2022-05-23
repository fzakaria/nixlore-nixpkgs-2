From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypandoc: 1.7.5 -> 1.8
Date: Mon, 23 May 2022 08:59:10 +0000
Message-ID: <174089.patch.696c236947af@nixpkgs.nixlore.dev>
In-Reply-To: <174089@nixpkgs.nixlore.dev>
References: <174089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174089/commits/696c236947af5ec9f773ffffc7d405b4314d070f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NicklasTegner/pypandoc/releases/tag/v1.8
---
 .../python-modules/pypandoc/default.nix           | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
index 8e46be2697ce..189f6c36bd29 100644
--- a/pkgs/development/python-modules/pypandoc/default.nix
+++ b/pkgs/development/python-modules/pypandoc/default.nix
@@ -1,14 +1,16 @@
-{ lib, substituteAll, buildPythonPackage, fetchPypi
+{ lib, substituteAll, buildPythonPackage, fetchPypi, isPy27
 , pandoc, texlive
 }:
 
 buildPythonPackage rec {
   pname = "pypandoc";
-  version = "1.7.5";
+  version = "1.8";
+
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-gCwmquF7ZBNsbQBpSdjOGDp9TZ+9Ty0FHmb0+59FylA=";
+    sha256 = "01nl7dzpf0hchrf4hkdr0a6bvhkrlaahbsh9905qprs407gzz1gr";
   };
 
   patches = [
@@ -20,6 +22,13 @@ buildPythonPackage rec {
     ./skip-tests.patch
   ];
 
+  # Test suite does some checks expecting files missing in the pypi tarball,
+  # creating faux versions of them is easier than patching the test out.
+  # https://github.com/NicklasTegner/pypandoc/issues/277
+  preCheck = ''
+    test ! -f release.md || ( echo "Remove preCheck workaround"; exit 1 )
+    echo '# making a release' > release.md
+  '';
   checkInputs = [
     texlive.combined.scheme-small
   ];
