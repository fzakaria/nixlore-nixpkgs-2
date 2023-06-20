From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.yeelight: 0.7.10 -> 0.7.11
Date: Tue, 20 Jun 2023 18:37:50 +0000
Message-ID: <238792.patch.5471a3f19c12@nixpkgs.nixlore.dev>
In-Reply-To: <238792@nixpkgs.nixlore.dev>
References: <238792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238792/commits/5471a3f19c1240a806a84512eeab2a2a7a022138
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/stavros/python-yeelight/-/compare/refs/tags/v0.7.10...v0.7.11

Changelog: https://gitlab.com/stavros/python-yeelight/-/blob/v0.7.11/CHANGELOG.md
---
 pkgs/development/python-modules/yeelight/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yeelight/default.nix b/pkgs/development/python-modules/yeelight/default.nix
index e31a9e45817a..5a19645b6b1f 100644
--- a/pkgs/development/python-modules/yeelight/default.nix
+++ b/pkgs/development/python-modules/yeelight/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitLab
+, flit-core
 , future
 , ifaddr
 , pytestCheckHook
@@ -9,18 +10,20 @@
 
 buildPythonPackage rec {
   pname = "yeelight";
-  version = "0.7.10";
-  format = "setuptools";
+  version = "0.7.11";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitLab {
     owner = "stavros";
     repo = "python-yeelight";
-    rev = "v${version}";
-    hash = "sha256-vUsL1CvhYRtv75gkmiPe/UkAtBDZPy1iK2BPUupMXz8=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NKW8f0Xi8kACot+qunJp+tz3ioSa5UGoeLmbPfjBaXg=";
   };
 
+  nativeBuildInputs = [ flit-core ];
+
   propagatedBuildInputs = [
     future
     ifaddr
@@ -41,6 +44,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for controlling YeeLight RGB bulbs";
     homepage = "https://gitlab.com/stavros/python-yeelight/";
+    changelog = "https://gitlab.com/stavros/python-yeelight/-/blob/v${version}/CHANGELOG.md";
     license = licenses.bsd2;
     maintainers = with maintainers; [ nyanloutre ];
   };
