From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.heatshrink2: add format
Date: Fri, 30 Jun 2023 18:44:55 +0000
Message-ID: <240777.patch.b5eac33a5990@nixpkgs.nixlore.dev>
In-Reply-To: <240777@nixpkgs.nixlore.dev>
References: <240777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240777/commits/b5eac33a5990d6f91c3686dff561a85b258d98f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 .../python-modules/heatshrink2/default.nix       | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
index db469ff784f5..dd37c7c0c0ad 100644
--- a/pkgs/development/python-modules/heatshrink2/default.nix
+++ b/pkgs/development/python-modules/heatshrink2/default.nix
@@ -1,24 +1,30 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchFromGitHub
-, lib
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "heatshrink2";
   version = "0.12.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "eerimoq";
     repo = "pyheatshrink";
-    rev = version;
+    rev = "refs/tags/${version}";
     fetchSubmodules = true;
     hash = "sha256-JthHYq78SYr49+sTNtLZ8GjtrHcr1dzXcPskTrb4M3o=";
   };
 
-  pythonImportsCheck = [ "heatshrink2" ];
+  pythonImportsCheck = [
+    "heatshrink2"
+  ];
 
   meta = with lib; {
-    description = "Compression using the Heatshrink algorithm in Python 3.";
+    description = "Compression using the Heatshrink algorithm";
     homepage = "https://github.com/eerimoq/pyheatshrink";
     license = licenses.isc;
     maintainers = with maintainers; [ prusnak ];
