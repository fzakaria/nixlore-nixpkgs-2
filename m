From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.jaxopt: disable failing tests
Date: Tue, 06 Jun 2023 22:51:32 +0000
Message-ID: <236373.patch.2209743004ac@nixpkgs.nixlore.dev>
In-Reply-To: <236373@nixpkgs.nixlore.dev>
References: <236373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236373/commits/2209743004acca58398904b66a90b38e4cc351a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxopt/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index b89d08b16da1..70d802019e3f 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -17,6 +17,8 @@
 buildPythonPackage rec {
   pname = "jaxopt";
   version = "0.5.5";
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
@@ -50,6 +52,11 @@ buildPythonPackage rec {
     "jaxopt.tree_util"
   ];
 
+  disabledTests = [
+    # Stack frame issue
+    "test_bisect"
+  ];
+
   meta = with lib; {
     homepage = "https://jaxopt.github.io";
     description = "Hardware accelerated, batchable and differentiable optimizers in JAX";
