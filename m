From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.flax: update dependencies
Date: Tue, 16 Aug 2022 11:02:10 +0000
Message-ID: <186937.patch.bd442c982088@nixpkgs.nixlore.dev>
In-Reply-To: <186937@nixpkgs.nixlore.dev>
References: <186937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186937/commits/bd442c982088fe622e2e8fa0b02dac36b2aae247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flax/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 5eda127fb1c0..f8d6b94ffa0a 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -7,6 +7,7 @@
 , msgpack
 , numpy
 , optax
+, rich
 , pytest-xdist
 , pytestCheckHook
 , tensorflow
@@ -23,6 +24,11 @@ buildPythonPackage rec {
     sha256 = "sha256-t24JZ08EmvuAINZC26OQI1icklUhUkfz6ZRKPr2COAw=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "rich~=11.1" rich
+  '';
+
   buildInputs = [ jaxlib ];
 
   propagatedBuildInputs = [
@@ -30,6 +36,7 @@ buildPythonPackage rec {
     msgpack
     numpy
     optax
+    rich
   ];
 
   pythonImportsCheck = [
