From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradient_statsd: propagate chardet
Date: Tue, 05 Jul 2022 22:58:36 +0000
Message-ID: <180290.patch.6785b339ccda@nixpkgs.nixlore.dev>
In-Reply-To: <180290@nixpkgs.nixlore.dev>
References: <180290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180290/commits/6785b339ccdab11cc44ae971077969b513b46f43
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gradient_statsd/default.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gradient_statsd/default.nix b/pkgs/development/python-modules/gradient_statsd/default.nix
index 180e20c9f560..e4d7127236e0 100644
--- a/pkgs/development/python-modules/gradient_statsd/default.nix
+++ b/pkgs/development/python-modules/gradient_statsd/default.nix
@@ -1,5 +1,11 @@
-{ lib, fetchPypi, buildPythonPackage
-, requests, datadog, configparser, python
+{ lib
+, fetchPypi
+, buildPythonPackage
+, chardet
+, configparser
+, datadog
+, requests
+, python
 }:
 
 buildPythonPackage rec {
@@ -11,8 +17,12 @@ buildPythonPackage rec {
     sha256 = "iWlNX43ZtvU73wz4+8DgDulQNOnssJGxTBkvAaLj530=";
   };
 
-  propagatedBuildInputs = [ requests datadog ]
-    ++ lib.optional python.isPy2 configparser;
+  propagatedBuildInputs = [
+    chardet
+    datadog
+    requests
+  ]
+  ++ lib.optional python.isPy2 configparser;
 
   pythonImportsCheck = [ "gradient_statsd" ];
 
