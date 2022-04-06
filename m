From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyro-ppl: disable on older Python releases
Date: Wed, 06 Apr 2022 07:53:26 +0000
Message-ID: <167491.patch.f627bb78f5cb@nixpkgs.nixlore.dev>
In-Reply-To: <167491@nixpkgs.nixlore.dev>
References: <167491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167491/commits/f627bb78f5cbb2bc63586fa375bcc0aa4f3fe807
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Adjust input
---
 .../python-modules/pyro-ppl/default.nix       | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
index d4837dd9fb14..2fe898d77b2b 100644
--- a/pkgs/development/python-modules/pyro-ppl/default.nix
+++ b/pkgs/development/python-modules/pyro-ppl/default.nix
@@ -1,25 +1,39 @@
-{ buildPythonPackage, fetchPypi, lib, pytorch, contextlib2
-, graphviz, networkx, six, opt-einsum, tqdm, pyro-api }:
+{ lib
+, buildPythonPackage
+, contextlib2
+, fetchPypi
+, graphviv
+, matplotlib
+, networkx
+, numpy
+, opt-einsum
+, pyro-api
+, pythonOlder
+, pytorch
+, tqdm
+}:
 
 buildPythonPackage rec {
-  version = "1.8.1";
   pname = "pyro-ppl";
+  version = "1.8.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version pname;
-    sha256 = "sha256-18BJ6y50haYStN2ZwkwwnMhgx8vGsZczhwNPVDbRyNY=";
+    hash = "sha256-18BJ6y50haYStN2ZwkwwnMhgx8vGsZczhwNPVDbRyNY=";
   };
 
   propagatedBuildInputs = [
-    pyro-api
-    pytorch
     contextlib2
-    # TODO(tom): graphviz pulls in a lot of dependencies - make
-    # optional when some time to figure out how.
-    graphviz
+    graphviv
+    matplotlib
     networkx
-    six
+    numpy
     opt-einsum
+    pyro-api
+    pytorch
     tqdm
   ];
 
@@ -33,10 +47,10 @@ buildPythonPackage rec {
 
   doCheck = false;
 
-  meta = {
+  meta = with lib; {
     description = "A Python library for probabilistic modeling and inference";
     homepage = "http://pyro.ai";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ teh georgewhewell ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ teh georgewhewell ];
   };
 }
