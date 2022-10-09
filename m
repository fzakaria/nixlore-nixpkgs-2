From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.yaspin: 2.1.0 -> 2.2.0
Date: Sun, 09 Oct 2022 16:23:37 +0000
Message-ID: <195252.patch.84e76a4d3563@nixpkgs.nixlore.dev>
In-Reply-To: <195252@nixpkgs.nixlore.dev>
References: <195252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195252/commits/84e76a4d356303b4bd029c0488de8ea983b97ade
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pavdmyt/yaspin/releases/tag/v2.2.0

- disable on older Python releases
- switch to pytestCheckHook
---
 .../python-modules/yaspin/default.nix         | 34 +++++++++++++++----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/yaspin/default.nix b/pkgs/development/python-modules/yaspin/default.nix
index 012ee677ae0e..9bad354d732c 100644
--- a/pkgs/development/python-modules/yaspin/default.nix
+++ b/pkgs/development/python-modules/yaspin/default.nix
@@ -1,27 +1,47 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchFromGitHub
-, lib
 , poetry-core
+, pytestCheckHook
+, pythonOlder
 , termcolor
 }:
 
 buildPythonPackage rec {
   pname = "yaspin";
-  version = "2.1.0";
+  version = "2.2.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "pavdmyt";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0vhh4mp706kz5fba8nvr9jm51jsd32xj97m3law6ixw3lj91sh1a";
+    hash = "sha256-Z+L0SaRe/uN20KS25Di40AjHww9QUjkFaw0Jgbe9yPg=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    termcolor
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
 
-  propagatedBuildInputs = [ termcolor ];
+  postPatch = ''
+    # https://github.com/pavdmyt/yaspin/pull/212
+    substituteInPlace pyproject.toml \
+      --replace 'termcolor-whl = "1.1.2"' 'termcolor = "*"'
+  '';
 
-  pythonImportsCheck = [ "yaspin" ];
+  pythonImportsCheck = [
+    "yaspin"
+  ];
 
   meta = with lib; {
     description = "Yet Another Terminal Spinner";
