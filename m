From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.preprocess-cancellation: Fetch from PyPi
Date: Mon, 02 May 2022 03:11:07 +0000
Message-ID: <171190.patch.03cac69a04d7@nixpkgs.nixlore.dev>
In-Reply-To: <171190@nixpkgs.nixlore.dev>
References: <171190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171190/commits/03cac69a04d76e1d468ec8ed8bf47b1a6a7d3a17
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../preprocess-cancellation/default.nix        | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/preprocess-cancellation/default.nix b/pkgs/development/python-modules/preprocess-cancellation/default.nix
index d671cb4d66eb..b89eb8480afb 100644
--- a/pkgs/development/python-modules/preprocess-cancellation/default.nix
+++ b/pkgs/development/python-modules/preprocess-cancellation/default.nix
@@ -1,26 +1,20 @@
-{ lib, fetchFromGitHub, buildPythonPackage, pythonOlder, poetry-core
-, pytestCheckHook, pytest-cov
+{ lib, fetchPypi, buildPythonPackage, pythonOlder
 , shapely }:
 
 buildPythonPackage rec {
   pname = "preprocess-cancellation";
   version = "0.2.0";
   disabled = pythonOlder "3.6"; # >= 3.6
-  format = "pyproject";
 
-  # No tests in PyPI
-  src = fetchFromGitHub {
-    owner = "kageurufu";
-    repo = "cancelobject-preprocessor";
-    rev = version;
-    hash = "sha256-mn3/etXA5dkL+IsyxwD4/XjU/t4/roYFVyqQxlLOoOI=";
+  src = fetchPypi {
+    inherit version;
+    pname = "preprocess_cancellation";
+    hash = "sha256-62hJTjXAof6DcW8qFOErPhze35RYdSvhys4A+UTZB2A=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
-
   propagatedBuildInputs = [ shapely ];
 
-  checkInputs = [ pytestCheckHook pytest-cov ];
+  pythonImportsCheck = [ "preprocess_cancellation" ];
 
   meta = with lib; {
     description = "Klipper GCode Preprocessor for Object Cancellation";
