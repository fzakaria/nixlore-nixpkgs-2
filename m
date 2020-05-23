From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.zigpy-homeassistant: 0.11.0 -> 0.19.0
Date: Sat, 23 May 2020 20:46:46 +0000
Message-ID: <88715.patch.3aa3a84d8ac0@nixpkgs.nixlore.dev>
In-Reply-To: <88715@nixpkgs.nixlore.dev>
References: <88715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88715/commits/3aa3a84d8ac0de311e99a26b1b27d07ed5232a94
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy-homeassistant/default.nix  | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-homeassistant/default.nix b/pkgs/development/python-modules/zigpy-homeassistant/default.nix
index 726f1fde4e64..c189694f3b1e 100644
--- a/pkgs/development/python-modules/zigpy-homeassistant/default.nix
+++ b/pkgs/development/python-modules/zigpy-homeassistant/default.nix
@@ -1,18 +1,21 @@
 { stdenv, buildPythonPackage, fetchPypi
-, aiohttp, crccheck, pycryptodome, pycrypto
+, aiohttp, crccheck, pycryptodome, pycrypto, voluptuous
 , pytest, pytest-asyncio, asynctest }:
 
-buildPythonPackage rec {
+let
+  version = "0.19.0";
   pname = "zigpy-homeassistant";
-  version = "0.11.0";
+
+in buildPythonPackage {
+  inherit pname version;
 
   nativeBuildInputs = [ pytest pytest-asyncio asynctest ];
   buildInputs = [ aiohttp pycryptodome ];
-  propagatedBuildInputs = [ crccheck pycrypto ];
+  propagatedBuildInputs = [ crccheck pycrypto voluptuous ];
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "021wg9yhz8dsif60r8s5621mf63bsayjjb2bimhq0am03ql0fysl";
+    sha256 = "1p0an7i78gn9h38y1pkafvnf0axj8a1ih734m90p2sxqzxxgz73p";
   };
 
   meta = with stdenv.lib; {
