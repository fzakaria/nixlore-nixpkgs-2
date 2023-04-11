From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] canonicaljson: 1.6.5 -> 2.0.0
Date: Tue, 11 Apr 2023 16:10:23 +0000
Message-ID: <225763.patch.5da4f0f877bf@nixpkgs.nixlore.dev>
In-Reply-To: <225763@nixpkgs.nixlore.dev>
References: <225763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225763/commits/5da4f0f877bf4ad89d772435b4eac29c8c475d1a
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 .../python-modules/canonicaljson/default.nix       | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/canonicaljson/default.nix b/pkgs/development/python-modules/canonicaljson/default.nix
index 0787d4d09718..0dd7a02a4aba 100644
--- a/pkgs/development/python-modules/canonicaljson/default.nix
+++ b/pkgs/development/python-modules/canonicaljson/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "canonicaljson";
-  version = "1.6.5";
+  version = "2.0.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-aN/BV7AR4H2Uv3S11MzAGVhYTtlC2d/V/dcGYJ6BzUs=";
+    hash = "sha256-4v2u8df63F2ctZvT0NQbBk3dppeAmsQyXc7XIdEvET8=";
   };
 
   nativeBuildInputs = [
@@ -28,20 +28,10 @@ buildPythonPackage rec {
     simplejson
   ];
 
-  passthru.optional-dependencies = {
-    frozendict = [
-      frozendict
-    ];
-  };
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
-  disabledTests = [
-    "test_frozen_dict"
-  ];
-
   pythonImportsCheck = [
     "canonicaljson"
   ];
