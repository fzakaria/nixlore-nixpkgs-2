From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiopvpc: 2.0.2 -> 2.1.2
Date: Sun, 23 May 2021 09:20:24 +0000
Message-ID: <124116.patch.adc36dcaf8bc@nixpkgs.nixlore.dev>
In-Reply-To: <124116@nixpkgs.nixlore.dev>
References: <124116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124116/commits/adc36dcaf8bcc43df86063a88395d08a9d74c9e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiopvpc/default.nix        | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/aiopvpc/default.nix b/pkgs/development/python-modules/aiopvpc/default.nix
index 489ca5d6f6fb..0b079e0d1a59 100644
--- a/pkgs/development/python-modules/aiopvpc/default.nix
+++ b/pkgs/development/python-modules/aiopvpc/default.nix
@@ -1,28 +1,28 @@
 { lib
 , aiohttp
 , async-timeout
+, backports-zoneinfo
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , poetry-core
 , pytest-asyncio
 , pytest-timeout
 , pytestCheckHook
 , pythonOlder
-, pytz
+, tzdata
 }:
 
 buildPythonPackage rec {
   pname = "aiopvpc";
-  version = "2.0.2";
-  disabled = pythonOlder "3.7";
+  version = "2.1.2";
+  disabled = pythonOlder "3.8";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "azogue";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1ajs4kbdlfn4h7f3d6lwkp4yl1rl7zyvj997nhsz93jjwxbajkpv";
+    sha256 = "0s8ki46dh39kw6qvsjcfcxa0gblyi33m3hry137kbi4lw5ws6qhr";
   };
 
   nativeBuildInputs = [
@@ -31,7 +31,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pytz
+    backports-zoneinfo
+    tzdata
     async-timeout
   ];
 
@@ -41,17 +42,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  patches = [
-    # Switch to poetry-core, https://github.com/azogue/aiopvpc/pull/10
-    (fetchpatch {
-      name = "use-peotry-core.patch";
-      url = "https://github.com/azogue/aiopvpc/commit/4bc2740ffd485a60acf579b4f3eb5ee6a353245c.patch";
-      sha256 = "0ynj7pqq3akdvdrvqcwnnslay3mn1q92qhk8fg95ppflzscixli6";
-    })
-  ];
-
   postPatch = ''
-    substituteInPlace pytest.ini --replace \
+    substituteInPlace pyproject.toml --replace \
       " --cov --cov-report term --cov-report html" ""
   '';
 
