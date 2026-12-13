From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.numcodecs: use fetchFromGitHub
Date: Sun, 13 Dec 2026 12:22:40 +0000
Message-ID: <601825.patch.d0de8c1540ca@nixpkgs.nixlore.dev>
In-Reply-To: <601825@nixpkgs.nixlore.dev>
References: <601825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601825/commits/d0de8c1540ca89ec25eaab3d4e9688ba0a1fe943
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numcodecs/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index 0c8bc6423111..b8545636c643 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -33,9 +33,12 @@ buildPythonPackage (finalAttrs: {
   version = "0.16.5";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-DQ+2CFL4TAvZVDzE0que79N/yO/MQQrNR3fmKh0wAxg=";
+  src = fetchFromGitHub {
+    owner = "zarr-developers";
+    repo = "numcodecs";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-H/sds2Unnk0MSORFPY5ye2ASx4ub0w522BikCxeYbwo=";
   };
 
   build-system = [
