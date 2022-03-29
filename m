From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.optax: run tests in parallel
Date: Tue, 29 Mar 2022 00:46:12 +0000
Message-ID: <166163.patch.74e077e369cc@nixpkgs.nixlore.dev>
In-Reply-To: <166163@nixpkgs.nixlore.dev>
References: <166163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166163/commits/74e077e369ccb972e94b8b0e5b9c8ba66d1b060f
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
index 6a3b6a9d3e67..ae8cfdbbc282 100644
--- a/pkgs/development/python-modules/optax/default.nix
+++ b/pkgs/development/python-modules/optax/default.nix
@@ -6,6 +6,7 @@
 , jaxlib
 , lib
 , numpy
+, pytest-xdist
 , pytestCheckHook
 }:
 
@@ -32,8 +33,10 @@ buildPythonPackage rec {
 
   checkInputs = [
     dm-haiku
+    pytest-xdist
     pytestCheckHook
   ];
+  pytestFlagsArray = [ "-n $NIX_BUILD_CORES" ];
 
   pythonImportsCheck = [
     "optax"
