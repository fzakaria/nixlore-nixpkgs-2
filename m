From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.datclasses-json: convert to build from source and run tests
Date: Wed, 05 May 2021 17:49:34 +0000
Message-ID: <121821.patch.0d3722b0cec2@nixpkgs.nixlore.dev>
In-Reply-To: <121821@nixpkgs.nixlore.dev>
References: <121821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121821/commits/0d3722b0cec216ea56fd76d1e15672de718cfce5
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dataclasses-json/default.nix              | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dataclasses-json/default.nix b/pkgs/development/python-modules/dataclasses-json/default.nix
index b5ae4915f5ee..7845568e74cc 100644
--- a/pkgs/development/python-modules/dataclasses-json/default.nix
+++ b/pkgs/development/python-modules/dataclasses-json/default.nix
@@ -1,18 +1,21 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , stringcase
 , typing-inspect
 , marshmallow-enum
+, python3Packages
 }:
 
 buildPythonPackage rec {
   pname = "dataclasses-json";
   version = "0.5.3";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-/hfak0z8TseS6+fpowNDTs9PX42KdwWs+758y9NL8a4=";
+  src = fetchFromGitHub {
+    owner = "lidatong";
+    repo = "dataclasses-json";
+    rev = "v${version}";
+    sha256 = "sha256-4Jh79aoGQzgjBqHiWrmeyIlU+jPnsBgvdpwyh5tAd4I=";
   };
 
   propagatedBuildInputs = [
@@ -21,6 +24,15 @@ buildPythonPackage rec {
     marshmallow-enum
   ];
 
+  checkInputs = with python3Packages; [
+    hypothesis
+    mypy
+    pytest
+  ];
+  # Ignoring the tests/test_annotations test because it fails due to not being
+  # able to find a library stub for 'mypy.main'.
+  checkPhase = "pytest --ignore tests/test_annotations.py";
+
   meta = with lib; {
     description = "Simple API for encoding and decoding dataclasses to and from JSON";
     homepage = "https://github.com/lidatong/dataclasses-json";
