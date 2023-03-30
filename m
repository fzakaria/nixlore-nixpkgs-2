From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python310Packages.slowapi: switch to pythonRelaxDepsHook
Date: Thu, 30 Mar 2023 08:58:33 +0000
Message-ID: <223891.patch.f79252abc3eb@nixpkgs.nixlore.dev>
In-Reply-To: <223891@nixpkgs.nixlore.dev>
References: <223891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223891/commits/f79252abc3eb82b49e3f1de4720891a629e24b1f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slowapi/default.nix          | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/slowapi/default.nix b/pkgs/development/python-modules/slowapi/default.nix
index b8f2741cc788..8d6131c811b8 100644
--- a/pkgs/development/python-modules/slowapi/default.nix
+++ b/pkgs/development/python-modules/slowapi/default.nix
@@ -9,6 +9,7 @@
 , pytestCheckHook
 , pythonAtLeast
 , pythonOlder
+, pythonRelaxDepsHook
 , redis
 , starlette
 }:
@@ -27,8 +28,18 @@ buildPythonPackage rec {
     hash = "sha256-IAB7JW8iVb5M610GVK0POXlSiya22KzNgr26BNvPC4Q=";
   };
 
+  pythonRelaxDeps = [
+    "limits"
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '["redis^3.4.1"]' '["redis"]'
+  '';
+
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -44,12 +55,6 @@ buildPythonPackage rec {
     starlette
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'limits = "^1.5"' 'limits = "*"' \
-      --replace 'redis = "^3.4.1"' 'redis = "*"'
-  '';
-
   disabledTests = [
     # AssertionError: Regex pattern 'parameter `request` must be an instance of starlette.requests.Request' does not match 'This portal is not running'.
     "test_endpoint_request_param_invalid"
