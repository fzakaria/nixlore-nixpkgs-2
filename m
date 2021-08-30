From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.cli-helpers: 2.1.0 -> 2.2.0
Date: Mon, 30 Aug 2021 07:38:01 +0000
Message-ID: <136148.patch.fdb3b7567b9c@nixpkgs.nixlore.dev>
In-Reply-To: <136148@nixpkgs.nixlore.dev>
References: <136148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136148/commits/fdb3b7567b9c97a0654b87494a77d888477d3128
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dbcli/cli_helpers/raw/v2.2.0/CHANGELOG
---
 .../python-modules/cli-helpers/default.nix    | 37 ++++++++++---------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
index 1dc04d707882..f1e8f8286dd8 100644
--- a/pkgs/development/python-modules/cli-helpers/default.nix
+++ b/pkgs/development/python-modules/cli-helpers/default.nix
@@ -1,37 +1,37 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27
-, backports_csv
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
 , configobj
 , mock
-, pytest
+, pytestCheckHook
 , tabulate
-, terminaltables
 , wcwidth
 }:
 
 buildPythonPackage rec {
   pname = "cli_helpers";
-  version = "2.1.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "dd6f164310f7d86fa3da1f82043a9c784e44a02ad49be932a80624261e56979b";
+  version = "2.2.0";
+
+  # PyPi only carries py3 wheel
+  src = fetchFromGitHub {
+    owner = "dbcli";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "19npq8snc3ycbjapqdjp7274rcj9rszf1c7iyp346rclb6w6ay6j";
   };
 
   propagatedBuildInputs = [
     configobj
-    terminaltables
     tabulate
     wcwidth
-  ] ++ (lib.optionals isPy27 [ backports_csv ]);
+  ];
 
-  # namespace collision between backport.csv and backports.configparser
-  doCheck = !isPy27;
+  disabled = pythonOlder "3.6";
 
-  checkInputs = [ pytest mock ];
+  checkInputs = [ pytestCheckHook mock ];
 
-  checkPhase = ''
-    py.test
-  '';
+  pythonImportsCheck = [ "cli_helpers" ];
 
   meta = with lib; {
     description = "Python helpers for common CLI tasks";
@@ -56,7 +56,8 @@ buildPythonPackage rec {
       Read the documentation at http://cli-helpers.rtfd.io
     '';
     homepage = "https://cli-helpers.readthedocs.io/en/stable/";
-    license = licenses.bsd3 ;
+    license = licenses.bsd3;
+    changelog = "https://github.com/dbcli/cli_helpers/raw/v${version}/CHANGELOG";
     maintainers = [ maintainers.kalbasit ];
   };
 }
