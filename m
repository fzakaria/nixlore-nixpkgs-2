From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tox: 3.26.0 -> 3.27.0
Date: Tue, 01 Nov 2022 03:27:38 +0000
Message-ID: <198874.patch.c8d2b72f5463@nixpkgs.nixlore.dev>
In-Reply-To: <198874@nixpkgs.nixlore.dev>
References: <198874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198874/commits/c8d2b72f5463c63d8f9a017082dbd9ecb11b1e06
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tox/default.nix            | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/tox/default.nix b/pkgs/development/python-modules/tox/default.nix
index ea14b92abf5c..a51db701943d 100644
--- a/pkgs/development/python-modules/tox/default.nix
+++ b/pkgs/development/python-modules/tox/default.nix
@@ -1,30 +1,41 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , packaging
 , pluggy
 , py
 , six
 , virtualenv
 , setuptools-scm
-, toml
+, tomli
 , filelock
 }:
 
 buildPythonPackage rec {
   pname = "tox";
-  version = "3.26.0";
-
-  buildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [ packaging pluggy py six virtualenv toml filelock ];
-
-  doCheck = false;
+  version = "3.27.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-RPPDR8aMLGh5nX1E8YCPnTlvyKGlAMvGJCUzdceuEH4=";
+    hash = "sha256-0slF8CoD1FATdKPVQwh3OA3rabIYsd+bfx0vKhC++vk=";
   };
 
+  buildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [
+    packaging
+    pluggy
+    py
+    six
+    virtualenv
+    filelock
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    tomli
+  ];
+
+  doCheck = false;
+
   meta = with lib; {
     description = "Virtualenv-based automation of test activities";
     homepage = "https://tox.readthedocs.io/";
