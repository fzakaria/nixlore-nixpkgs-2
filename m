From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.zcs: disable on older Python releases
Date: Mon, 26 Dec 2022 05:38:38 +0000
Message-ID: <207799.patch.78afbf2b9e2c@nixpkgs.nixlore.dev>
In-Reply-To: <207799@nixpkgs.nixlore.dev>
References: <207799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207799/commits/78afbf2b9e2c42e37a50eb2638a501cade628139
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zcs/default.nix            | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zcs/default.nix b/pkgs/development/python-modules/zcs/default.nix
index 929342ac3f17..723ace81de09 100644
--- a/pkgs/development/python-modules/zcs/default.nix
+++ b/pkgs/development/python-modules/zcs/default.nix
@@ -4,32 +4,43 @@
 , python
 , yacs
 , boxx
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "zcs";
   version = "0.1.25";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-/QIyRQtxLDVW+vcQi5bL8rJ0o3+OhqGhQEALR1YO1pg=";
+    hash = "sha256-/QIyRQtxLDVW+vcQi5bL8rJ0o3+OhqGhQEALR1YO1pg=";
   };
 
   patches = [
     ./fix-test-yaml.patch
   ];
 
-  propagatedBuildInputs = [ yacs ];
+  propagatedBuildInputs = [
+    yacs
+  ];
 
-  pythonImportsCheck = [ "zcs" ];
+  pythonImportsCheck = [
+    "zcs"
+  ];
+
+  checkInputs = [
+    boxx
+  ];
 
-  checkInputs = [ boxx ];
   checkPhase = ''
     ${python.interpreter} test/test_zcs.py
   '';
 
   meta = with lib; {
-    description = "A flexible powerful configuration system which takes advantage of both argparse and yacs";
+    description = "Configuration system which takes advantage of both argparse and yacs";
     homepage = "https://github.com/DIYer22/zcs";
     license = licenses.mit;
     maintainers = with maintainers; [ lucasew ];
