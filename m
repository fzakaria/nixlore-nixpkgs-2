From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.pyspark: add bashNonInteractive for the script shebangs
Date: Sun, 13 Dec 2026 20:26:21 +0000
Message-ID: <602001.patch.204cc34d3836@nixpkgs.nixlore.dev>
In-Reply-To: <602001@nixpkgs.nixlore.dev>
References: <602001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602001/commits/204cc34d38368de01de0f97c40e1d9e3bea763d3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyspark/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyspark/default.nix b/pkgs/development/python-modules/pyspark/default.nix
index 170cebc5783e..ac0cdb67897f 100644
--- a/pkgs/development/python-modules/pyspark/default.nix
+++ b/pkgs/development/python-modules/pyspark/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   buildPythonPackage,
   fetchPypi,
 
@@ -48,6 +49,9 @@ buildPythonPackage (finalAttrs: {
                   'export PYTHONPATH="''${SPARK_HOME}/..:''${SPARK_HOME}/python/:$PYTHONPATH"'
   '';
 
+  # Shebangs of bin/beeline, bin/pyspark, bin/spark-* and bin/load-spark-env.sh
+  buildInputs = [ bashNonInteractive ];
+
   dependencies = [ py4j ];
 
   optional-dependencies = {
