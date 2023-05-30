From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.hdfs: add optional-dependencies
Date: Tue, 30 May 2023 22:15:54 +0000
Message-ID: <235074.patch.5c0a558e5176@nixpkgs.nixlore.dev>
In-Reply-To: <235074@nixpkgs.nixlore.dev>
References: <235074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235074/commits/5c0a558e5176e3af8e8c5940559ec6d0af386f5d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hdfs/default.nix           | 34 ++++++++++++++++---
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
index 3423934709c4..dd36cf674791 100644
--- a/pkgs/development/python-modules/hdfs/default.nix
+++ b/pkgs/development/python-modules/hdfs/default.nix
@@ -1,12 +1,14 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , docopt
 , fastavro
 , fetchFromGitHub
-, lib
 , nose
+, pandas
 , pytestCheckHook
 , pythonOlder
 , requests
+, requests-kerberos
 , six
 }:
 
@@ -24,11 +26,33 @@ buildPythonPackage rec {
     hash = "sha256-94Q3IUoX1Cb+uRqvsfpVZJ1koJSx5cQ3/XpYJ0gkQNU=";
   };
 
-  propagatedBuildInputs = [ docopt requests six ];
+  propagatedBuildInputs = [
+    docopt
+    requests
+    six
+  ];
 
-  nativeCheckInputs = [ fastavro nose pytestCheckHook ];
+  passthru.optional-dependencies = {
+    avro = [
+      fastavro
+    ];
+    kerberos = [
+      requests-kerberos
+    ];
+    dataframe = [
+      fastavro
+      pandas
+    ];
+  };
+
+  nativeCheckInputs = [
+    nose
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
-  pythonImportsCheck = [ "hdfs" ];
+  pythonImportsCheck = [
+    "hdfs"
+  ];
 
   meta = with lib; {
     description = "Python API and command line interface for HDFS";
