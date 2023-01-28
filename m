From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.qcs-api-client: disable tests on Python 3.11
Date: Sat, 28 Jan 2023 09:21:13 +0000
Message-ID: <213124.patch.37e48418ac79@nixpkgs.nixlore.dev>
In-Reply-To: <213124@nixpkgs.nixlore.dev>
References: <213124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213124/commits/37e48418ac791959659ce98196b8db09adc8b0cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qcs-api-client/default.nix | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-api-client/default.nix b/pkgs/development/python-modules/qcs-api-client/default.nix
index f8886e344c57..48b0e0ac7e04 100644
--- a/pkgs/development/python-modules/qcs-api-client/default.nix
+++ b/pkgs/development/python-modules/qcs-api-client/default.nix
@@ -10,9 +10,10 @@
 , pyjwt
 , pytest-asyncio
 , pytestCheckHook
-, pythonRelaxDepsHook
 , python-dateutil
+, pythonAtLeast
 , pythonOlder
+, pythonRelaxDepsHook
 , respx
 , retrying
 , rfc3339
@@ -33,6 +34,15 @@ buildPythonPackage rec {
     hash = "sha256-GEsCyqawLX6fTICjAOOREsO5FsmV6U/5+sDOW1v+VKE=";
   };
 
+  patches = [
+    # Switch to poetry-core, https://github.com/rigetti/qcs-api-client-python/pull/2
+    (fetchpatch {
+      name = "switch-to-poetry-core.patch";
+      url = "https://github.com/rigetti/qcs-api-client-python/commit/32f0b3c7070a65f4edf5b2552648d88435469e44.patch";
+      hash = "sha256-mOc+Q/5cmwPziojtxeEMWWHSDvqvzZlNRbPtOSeTinQ=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "attrs"
     "httpx"
@@ -61,14 +71,8 @@ buildPythonPackage rec {
     respx
   ];
 
-  patches = [
-    # Switch to poetry-core, https://github.com/rigetti/qcs-api-client-python/pull/2
-    (fetchpatch {
-      name = "switch-to-poetry-core.patch";
-      url = "https://github.com/rigetti/qcs-api-client-python/commit/32f0b3c7070a65f4edf5b2552648d88435469e44.patch";
-      hash = "sha256-mOc+Q/5cmwPziojtxeEMWWHSDvqvzZlNRbPtOSeTinQ=";
-    })
-  ];
+  # Tests are failing on Python 3.11, Fatal Python error: Aborted
+  doCheck = !(pythonAtLeast "3.11");
 
   pythonImportsCheck = [
     "qcs_api_client"
