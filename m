From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.typepy: add optional-dependencies
Date: Wed, 30 Aug 2023 21:25:07 +0000
Message-ID: <252439.patch.6f692f64c9db@nixpkgs.nixlore.dev>
In-Reply-To: <252439@nixpkgs.nixlore.dev>
References: <252439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252439/commits/6f692f64c9dbcc5558d68658c5dd30dc1b6a8266
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/typepy/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/typepy/default.nix b/pkgs/development/python-modules/typepy/default.nix
index a1d9e7df1534b..c5c393b29c01a 100644
--- a/pkgs/development/python-modules/typepy/default.nix
+++ b/pkgs/development/python-modules/typepy/default.nix
@@ -26,14 +26,23 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     mbstrdecoder
-    python-dateutil
-    pytz
-    packaging
   ];
 
+  passthru.optional-dependencies = {
+    datetime = [
+      python-dateutil
+      pytz
+      packaging
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
     tcolorpy
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+
+  pythonImportsCheck = [
+    "typepy"
   ];
 
   meta = with lib; {
