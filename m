From: "Miao, ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.web3: update to 6.3.0
Date: Fri, 05 May 2023 08:51:56 +0000
Message-ID: <230065.patch.57f73bd44436@nixpkgs.nixlore.dev>
In-Reply-To: <230065@nixpkgs.nixlore.dev>
References: <230065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230065/commits/57f73bd444360cafdef9fbf5d36381249d3a462f
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/web3/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index c31fe93b0220..0b285bd514d1 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "web3";
-  version = "5.31.1";
+  version = "6.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "ethereum";
     repo = "web3.py";
     rev = "v${version}";
-    hash = "sha256-YsAbPI9Y6z+snKZ9NsA0YSpB38n+ra4+Ei6COYFe8v4=";
+    hash = "sha256-p3Dpmb0BST1nbh42q/eK/DjQqoIPHvNr2KllRpTgFFw=";
   };
 
   nativeBuildInputs = [
@@ -72,6 +72,10 @@ buildPythonPackage rec {
 
   doCheck = false;
 
+  postPatch = ''
+    substituteInPlace setup.py --replace "types-protobuf==3.19.13" "types-protobuf"
+  '';
+
   pythonImportsCheck = [
     "web3"
   ];
