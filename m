From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/79] pythonPackages.natsort: cleanup
Date: Sun, 07 Mar 2021 21:01:32 +0000
Message-ID: <115365.patch.66dc58ce7df7@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/66dc58ce7df7c858e825e5b2a62389107b1d6f1e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/natsort/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/natsort/default.nix b/pkgs/development/python-modules/natsort/default.nix
index d475f21fcb51..a7ec94d6cd15 100644
--- a/pkgs/development/python-modules/natsort/default.nix
+++ b/pkgs/development/python-modules/natsort/default.nix
@@ -7,13 +7,20 @@
 , pytest-mock
 , hypothesis
 , glibcLocales
-, pathlib ? null
+, pathlib
 , isPy3k
 }:
 
 buildPythonPackage rec {
   pname = "natsort";
   version = "7.1.1";
+  # Does not support Python 2
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "00c603a42365830c4722a2eb7663a25919551217ec09a243d3399fa8dd4ac403";
+  };
 
   checkInputs = [
     pytest
@@ -25,14 +32,6 @@ buildPythonPackage rec {
   # pathlib was made part of standard library in 3.5:
   ++ (lib.optionals (pythonOlder "3.4") [ pathlib ]);
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "00c603a42365830c4722a2eb7663a25919551217ec09a243d3399fa8dd4ac403";
-  };
-
-  # Does not support Python 2
-  disabled = !isPy3k;
-
   # testing based on project's tox.ini
   # natsort_keygen has pytest mock issues
   checkPhase = ''
@@ -44,5 +43,6 @@ buildPythonPackage rec {
     description = "Natural sorting for python";
     homepage = "https://github.com/SethMMorton/natsort";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
