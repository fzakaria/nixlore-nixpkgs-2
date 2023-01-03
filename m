From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] opentsne: add tests
Date: Tue, 03 Jan 2023 22:00:31 +0000
Message-ID: <208939.patch.c764d7ab2ce0@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/c764d7ab2ce0a22e475fe81a7040431ec183053c
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentsne/default.nix       | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
index 89747e9d3030..a867782134f3 100644
--- a/pkgs/development/python-modules/opentsne/default.nix
+++ b/pkgs/development/python-modules/opentsne/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
@@ -8,6 +9,8 @@
 , numpy
 , scikit-learn
 , scipy
+, pytestCheckHook
+, fetchurl
 }:
 
 buildPythonPackage rec {
@@ -35,11 +38,31 @@ buildPythonPackage rec {
     scipy
   ];
 
-  # No such file or directory: 'data/macosko_2015.pkl.gz'
-  doCheck = false;
-
   pythonImportsCheck = [ "openTSNE" ];
 
+  doCheck = true;
+
+  checkInputs = [ pytestCheckHook ];
+
+  preCheck = let
+    macosko2015 = fetchurl {
+      url = "https://file.biolab.si/opentsne/benchmark/macosko_2015.pkl.gz";
+      hash = "sha256-WFhQwfdmtaNRR1olTj6EWlWceajoL/12WA+t1HzDrvA=";
+    };
+  in ''
+    mkdir -p data
+    ln -s ${macosko2015} data/macosko_2015.pkl.gz
+
+    # ensure tests find installed package, not source dir
+    mv openTSNE openTSNE.hidden
+  '';
+
+  disabledTests = lib.optionals (!stdenv.hostPlatform.isx86_64) [
+    # overly precise comparison against reference
+    # presumably calculated on x86
+    "test_iris"
+  ];
+
   meta = with lib; {
     description = "A modular Python implementation of t-Distributed Stochasitc Neighbor Embedding (t-SNE)";
     homepage = "https://opentsne.readthedocs.io";
