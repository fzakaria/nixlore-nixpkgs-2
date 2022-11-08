From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.gql: use optional-dependencies
Date: Tue, 08 Nov 2022 08:13:30 +0000
Message-ID: <200163.patch.2f9d6a033cb9@nixpkgs.nixlore.dev>
In-Reply-To: <200163@nixpkgs.nixlore.dev>
References: <200163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200163/commits/2f9d6a033cb92d8c7524e59548f990cc02087ad8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gql/default.nix            | 35 ++++++++++++++-----
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index 2adcf894dcca..bd41fd24ee10 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   version = "3.4.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "graphql-python";
@@ -35,14 +35,8 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    aiohttp
     backoff
-    botocore
     graphql-core
-    requests
-    requests-toolbelt
-    urllib3
-    websockets
     yarl
   ];
 
@@ -54,7 +48,32 @@ buildPythonPackage rec {
     pytest-console-scripts
     pytestCheckHook
     vcrpy
-  ];
+  ] ++ passthru.optional-dependencies.all;
+
+  passthru.optional-dependencies = {
+    all = [
+      aiohttp
+      botocore
+      requests
+      requests-toolbelt
+      urllib3
+      websockets
+    ];
+    aiohttp = [
+      aiohttp
+    ];
+    requests = [
+      requests
+      requests-toolbelt
+      urllib3
+    ];
+    websockets = [
+      websockets
+    ];
+    botocore = [
+      botocore
+    ];
+  };
 
   preCheck = ''
     export PATH=$out/bin:$PATH
