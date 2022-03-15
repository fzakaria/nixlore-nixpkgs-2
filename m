From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ndspy: 3.0.0 -> 4.0.0
Date: Tue, 15 Mar 2022 20:51:46 +0000
Message-ID: <164316.patch.b3559b7817d0@nixpkgs.nixlore.dev>
In-Reply-To: <164316@nixpkgs.nixlore.dev>
References: <164316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164316/commits/b3559b7817d057ee04dfdfe8dcf8da2d892bc6ba
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ndspy/default.nix            | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ndspy/default.nix b/pkgs/development/python-modules/ndspy/default.nix
index 9c4d91df9d65..be3510823b38 100644
--- a/pkgs/development/python-modules/ndspy/default.nix
+++ b/pkgs/development/python-modules/ndspy/default.nix
@@ -1,18 +1,19 @@
-{ lib, buildPythonPackage, fetchPypi, crcmod }:
+{ lib, buildPythonPackage, fetchFromGitHub, crcmod, pytestCheckHook }:
 
 buildPythonPackage rec {
   pname = "ndspy";
-  version = "3.0.0";
+  version = "4.0.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1s0i81gspas22bjwk9vhy3x5sw1svyybk7c2j1ixc77drr9ym20a";
+  src = fetchFromGitHub {
+    owner = "RoadrunnerWMC";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0x3sp10had1mq192m7kgjivvs8kpjagxjgj9d4z95dfjhzzbjh70";
   };
 
   propagatedBuildInputs = [ crcmod ];
-
-  doCheck = false; # there are no tests
-  pythonImportsCheck = [ "ndspy" ];
+  checkInputs = [ pytestCheckHook ];
+  preCheck = "cd tests";
 
   meta = with lib; {
     homepage = "https://github.com/RoadrunnerWMC/ndspy";
