From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ds-store: 1.3.0 -> 1.3.1
Date: Fri, 28 Apr 2023 22:51:16 +0000
Message-ID: <228814.patch.7af2b8674810@nixpkgs.nixlore.dev>
In-Reply-To: <228814@nixpkgs.nixlore.dev>
References: <228814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228814/commits/7af2b867481052cbc694d030add96981c18ee1f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/al45tair/ds_store/compare/refs/tags/v1.3.0...v1.3.1
---
 .../python-modules/ds-store/default.nix       | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ds-store/default.nix b/pkgs/development/python-modules/ds-store/default.nix
index e3fc9a695543..47d58964f475 100644
--- a/pkgs/development/python-modules/ds-store/default.nix
+++ b/pkgs/development/python-modules/ds-store/default.nix
@@ -3,24 +3,39 @@
 , fetchFromGitHub
 , mac_alias
 , pytestCheckHook
+, pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "ds-store";
-  version = "1.3.0";
+  version = "1.3.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "al45tair";
-    repo = pname;
+    repo = "ds_store";
     rev = "refs/tags/v${version}";
-    sha256 = "1zmhnz110dvisydp5h6s0ry2v9qf4rgr60xhhlak0c66zpvlkkl0";
+    hash = "sha256-45lmkE61uXVCBUMyVVzowTJoALY1m9JI68s7Yb0vCks=";
   };
 
-  propagatedBuildInputs = [ mac_alias ];
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    mac_alias
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
-  pythonImportsCheck = [ "ds_store" ];
+  pythonImportsCheck = [
+    "ds_store"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/al45tair/ds_store";
