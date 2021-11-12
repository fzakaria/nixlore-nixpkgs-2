From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.knack: 0.8.2 -> 0.9.0
Date: Fri, 12 Nov 2021 16:03:49 +0000
Message-ID: <145642.patch.44ed434cd432@nixpkgs.nixlore.dev>
In-Reply-To: <145642@nixpkgs.nixlore.dev>
References: <145642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145642/commits/44ed434cd43244d4a9b570e362a8648dad1705a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/knack/default.nix          | 36 ++++++++++---------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/knack/default.nix b/pkgs/development/python-modules/knack/default.nix
index 5a05449e610b..16bfee588b54 100644
--- a/pkgs/development/python-modules/knack/default.nix
+++ b/pkgs/development/python-modules/knack/default.nix
@@ -1,51 +1,55 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , argcomplete
-, colorama
 , jmespath
 , pygments
 , pyyaml
-, six
 , tabulate
 , mock
 , vcrpy
-, pytest
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "knack";
-  version = "0.8.2";
+  version = "0.9.0";
+  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "4eaa50a1c5e79d1c5c8e5e1705b661721b0b83a089695e59e229cc26c64963b9";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1kjg62slxy6ixb3af72qg6n9vid78bh29vh3vaq3vsk5yxz5az2y";
   };
 
   propagatedBuildInputs = [
     argcomplete
-    colorama
     jmespath
     pygments
     pyyaml
-    six
     tabulate
   ];
 
   checkInputs = [
-    mock
     vcrpy
-    pytest
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    HOME=$TMPDIR pytest .
+  preCheck = ''
+    export HOME=$(mktemp -d);
   '';
 
+  pythonImportsCheck = [
+    "knack"
+  ];
+
   meta = with lib; {
-    homepage = "https://github.com/microsoft/knack";
     description = "A Command-Line Interface framework";
-    platforms = platforms.all;
+    homepage = "https://github.com/microsoft/knack";
     license = licenses.mit;
     maintainers = with maintainers; [ jonringer ];
   };
