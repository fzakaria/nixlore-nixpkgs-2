From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.greeneye-monitor: 3.0.3 -> 4.0
Date: Sat, 10 Jun 2023 20:18:02 +0000
Message-ID: <237109.patch.2da59ab0b055@nixpkgs.nixlore.dev>
In-Reply-To: <237109@nixpkgs.nixlore.dev>
References: <237109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237109/commits/2da59ab0b0555b300fbeec9d4f3dccab86767c91
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jkeljo/greeneye-monitor/compare/refs/tags/v3.0.3...v4.0

Changelog: https://github.com/jkeljo/greeneye-monitor/blob/v4.0/CHANGELOG.rst
---
 .../greeneye-monitor/default.nix              | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/greeneye-monitor/default.nix b/pkgs/development/python-modules/greeneye-monitor/default.nix
index 40b1b68fef4d..d29a754aa86e 100644
--- a/pkgs/development/python-modules/greeneye-monitor/default.nix
+++ b/pkgs/development/python-modules/greeneye-monitor/default.nix
@@ -1,25 +1,25 @@
 { lib
+, aiohttp
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
-, aiohttp
-, siobrultech-protocols
 , pytestCheckHook
+, pythonOlder
+, siobrultech-protocols
 }:
 
 buildPythonPackage rec {
   pname = "greeneye-monitor";
-  version = "3.0.3";
+  version = "4.0";
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.10";
 
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "jkeljo";
     repo = "greeneye-monitor";
-    rev = "v${version}";
-    hash = "sha256-weZTOVFBlB6TxFs8pLWfyB7WD/bn3ljBjX2tVi1Zc/I=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-kMyFerb6T5316cr4T5hSo4HcpO5Hl5l+bMor5jon9yY=";
   };
 
   postPatch = ''
@@ -36,12 +36,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "greeneye.monitor" ];
+  pythonImportsCheck = [
+    "greeneye.monitor"
+  ];
 
-  meta = {
+  meta = with lib; {
     description = "Receive data packets from GreenEye Monitor";
     homepage = "https://github.com/jkeljo/greeneye-monitor";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
+    changelog = "https://github.com/jkeljo/greeneye-monitor/blob/v${version}/CHANGELOG.rst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dotlambda ];
   };
 }
