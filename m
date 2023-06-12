From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix for new python3Packages behaviour and rebase
Date: Mon, 12 Jun 2023 08:30:10 +0000
Message-ID: <237313.patch.68602593da4d@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313/commits/68602593da4db55f7448599bcc00d46e43b1ed73
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/core.nix | 57 ++++++++++---------
 1 file changed, 29 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index 7a739443c37a..c125dc859b3f 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -8,9 +8,7 @@
   spdx-license-list-data,
   replaceVars,
 }:
-
-with python3Packages;
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "platformio";
   version = "6.1.18";
   pyproject = true;
@@ -30,7 +28,7 @@ buildPythonApplication rec {
 
   patches = [
     (replaceVars ./interpreter.patch {
-      interpreter = (python3Packages.python.withPackages (_: propagatedBuildInputs)).interpreter;
+      inherit (python3Packages.python.withPackages (_: propagatedBuildInputs)) interpreter;
     })
     (replaceVars ./use-local-spdx-license-list.patch {
       spdx_license_list_data = spdx-license-list-data.json;
@@ -55,36 +53,39 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [
     installShellFiles
-    setuptools
+    python3Packages.setuptools
   ];
 
   pythonRelaxDeps = true;
 
   propagatedBuildInputs =
     [
-      aiofiles
-      ajsonrpc
-      bottle
-      click
-      click-completion
-      colorama
       git
-      lockfile
-      marshmallow
-      pyelftools
-      pyserial
-      requests
-      semantic-version
-      setuptools
       spdx-license-list-data.json
-      starlette
-      tabulate
-      uvicorn
-      wsproto
-      zeroconf
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      chardet
+    ++ (map (p: python3Packages.${p})
+      [
+        "aiofiles"
+        "ajsonrpc"
+        "bottle"
+        "click"
+        "click-completion"
+        "colorama"
+        "lockfile"
+        "marshmallow"
+        "pyelftools"
+        "pyserial"
+        "requests"
+        "semantic-version"
+        "setuptools"
+        "starlette"
+        "tabulate"
+        "uvicorn"
+        "wsproto"
+        "zeroconf"
+      ])
+    ++ lib.optionals (python3Packages.stdenv.hostPlatform.isDarwin && python3Packages.hostPlatform.isAarch64) [
+      python3Packages.chardet
     ];
 
   preCheck = ''
@@ -93,8 +94,8 @@ buildPythonApplication rec {
   '';
 
   nativeCheckInputs = [
-    jsondiff
-    pytestCheckHook
+    python3Packages.jsondiff
+    python3Packages.pytestCheckHook
   ];
 
   # Install udev rules into a separate output so all of platformio-core is not a dependency if
@@ -203,7 +204,7 @@ buildPythonApplication rec {
     ]);
 
   passthru = {
-    python = python3Packages.python;
+    inherit (python3Packages) python;
   };
 
   meta = with lib; {
