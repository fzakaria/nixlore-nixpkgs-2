From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.edalize: 0.4.1 -> 0.5.0
Date: Sat, 29 Apr 2023 18:01:08 +0000
Message-ID: <228959.patch.5fca56b3fbd5@nixpkgs.nixlore.dev>
In-Reply-To: <228959@nixpkgs.nixlore.dev>
References: <228959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228959/commits/5fca56b3fbd5f631d3463dd9ef5833d501439dd6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/olofk/edalize/compare/refs/tags/v0.4.1...v0.5.0

Changelog: https://github.com/olofk/edalize/releases/tag/v0.5.0
---
 .../python-modules/edalize/default.nix            | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index f3c1376336ce..9455cdc1b81d 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -4,6 +4,7 @@
 , coreutils
 , jinja2
 , pandas
+, pyparsing
 , pytestCheckHook
 , pythonOlder
 , which
@@ -12,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "edalize";
-  version = "0.4.1";
+  version = "0.5.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "olofk";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-h6b0mdAUR4NsN2SpnLu5OgS9Fy9ZRitG+5Sbon1jlUM=";
+    hash = "sha256-jsrJr/iuezh9/KL0PykWB1XKev4Wr5QeDh0ZWNMZSp8=";
   };
 
   postPatch = ''
@@ -34,12 +35,18 @@ buildPythonPackage rec {
     jinja2
   ];
 
+  passthru.optional-dependencies = {
+    reporting = [
+      pandas
+      pyparsing
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
-    pandas
     which
     yosys
-  ];
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   pythonImportsCheck = [
     "edalize"
