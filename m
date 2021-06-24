From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huisbaasje-client: run tests
Date: Thu, 24 Jun 2021 21:15:30 +0000
Message-ID: <128044.patch.d29962ab57b8@nixpkgs.nixlore.dev>
In-Reply-To: <128044@nixpkgs.nixlore.dev>
References: <128044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128044/commits/d29962ab57b8c61ec716ac080b757ed48e0432d3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../huisbaasje-client/default.nix             | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/huisbaasje-client/default.nix b/pkgs/development/python-modules/huisbaasje-client/default.nix
index 2ca1768342d4..a8db5e2abc93 100644
--- a/pkgs/development/python-modules/huisbaasje-client/default.nix
+++ b/pkgs/development/python-modules/huisbaasje-client/default.nix
@@ -1,33 +1,37 @@
 { lib
 , buildPythonPackage
 , pythonOlder
-, fetchPypi
+, fetchFromGitHub
 , aiohttp
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "huisbaasje-client";
   version = "0.1.0";
 
-  disabled = pythonOlder "3.6"; # requires python version >=3.6
+  disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "6bc02384c37aba01719269b05882572050c80cd9abf98caa38519308e05b7db8";
+  src = fetchFromGitHub {
+    owner = "dennisschroer";
+    repo = "huisbaasje-client";
+    rev = "v${version}";
+    sha256 = "113aymffyz1nki3a43j5cyj87qa0762j38qlz0wd5px7diwjxsfl";
   };
 
   propagatedBuildInputs = [
     aiohttp
   ];
 
-  # no tests on PyPI, no tags on GitHub
-  doCheck = false;
+  checkInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "huisbaasje.huisbaasje" ];
 
   meta = with lib; {
     description = "Client for Huisbaasje";
-    homepage = "https://github.com/denniss17/huisbaasje-client";
+    homepage = "https://github.com/dennisschroer/huisbaasje-client";
     license = licenses.asl20;
     maintainers = with maintainers; [ dotlambda ];
   };
