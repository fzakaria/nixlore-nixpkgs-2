From: "Luiz Irber" <contact+github@luizirber.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] python3Packages.tox: 3.27.1 -> 4.0.16
Date: Fri, 23 Dec 2022 02:40:16 +0000
Message-ID: <207364.patch.67eb2ef7c908@nixpkgs.nixlore.dev>
In-Reply-To: <207364@nixpkgs.nixlore.dev>
References: <207364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207364/commits/67eb2ef7c908d7abea63c0a9ce018be9b89ec4bb
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tox/default.nix            | 45 +++++++++++++++----
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tox/default.nix b/pkgs/development/python-modules/tox/default.nix
index 9c167a7614c8..936f8e55fd12 100644
--- a/pkgs/development/python-modules/tox/default.nix
+++ b/pkgs/development/python-modules/tox/default.nix
@@ -10,26 +10,53 @@
 , toml
 , tomli
 , filelock
+, hatchling
+, hatch-vcs
+, platformdirs
+, pyproject-api
+, colorama
+, chardet
+, cachetools
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "tox";
-  version = "3.27.1";
+  version = "4.0.16";
+  format = "pyproject";
 
-  buildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [ packaging pluggy py six virtualenv filelock ]
-                          ++ lib.optional (pythonOlder "3.11") tomli;
+  buildInputs = [
+    hatchling
+    hatch-vcs
+  ];
+  propagatedBuildInputs = [
+    cachetools
+    chardet
+    colorama
+    filelock
+    packaging
+    platformdirs
+    pluggy
+    py
+    pyproject-api
+    six
+    toml
+    virtualenv
+  ]
+  ++ lib.optional
+    (pythonOlder "3.11")
+    tomli;
 
   doCheck = false;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-sqkg41pmjMBpQv/RzzpPsiGk2QnKchkftthLCxinvgQ=";
-  };
+  src = fetchPypi
+    {
+      inherit pname version;
+      hash = "sha256-lo/E4nEQ3v3xWXKJPLFf4WafM4yECNiDUHdGL7B+B/4=";
+    };
 
   meta = with lib; {
-    description = "Virtualenv-based automation of test activities";
+    description = "A generic virtualenv management and test command line tool";
     homepage = "https://tox.readthedocs.io/";
     license = licenses.mit;
   };
