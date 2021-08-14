From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tzlocal: enable tests
Date: Sat, 14 Aug 2021 16:25:26 +0000
Message-ID: <134052.patch.2c7d31cab02b@nixpkgs.nixlore.dev>
In-Reply-To: <134052@nixpkgs.nixlore.dev>
References: <134052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134052/commits/2c7d31cab02bddaa94ed938a4660c66cc7ab2855
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tzlocal/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tzlocal/default.nix b/pkgs/development/python-modules/tzlocal/default.nix
index 56f05779ae8f..51cc5272b7df 100644
--- a/pkgs/development/python-modules/tzlocal/default.nix
+++ b/pkgs/development/python-modules/tzlocal/default.nix
@@ -2,8 +2,10 @@
 , backports-zoneinfo
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , pytz
+, pythonOlder
+, pytest-mock
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -22,8 +24,15 @@ buildPythonPackage rec {
     backports-zoneinfo
   ];
 
-  # test fail (timezone test fail)
-  doCheck = false;
+  checkInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  disabledTests = [
+    # Timezone test fail
+    "test_symlink_localtime"
+  ];
 
   pythonImportsCheck = [ "tzlocal" ];
 
