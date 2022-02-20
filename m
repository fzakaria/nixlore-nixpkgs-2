From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fints: fix Python 3.10 compatibility
Date: Sun, 20 Feb 2022 01:54:17 +0000
Message-ID: <160992.patch.55fa463050f3@nixpkgs.nixlore.dev>
In-Reply-To: <160992@nixpkgs.nixlore.dev>
References: <160992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160992/commits/55fa463050f3bfccade87a86f957e431ba11a114
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fints/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
index 7972a9374c78..29148b7c3022 100644
--- a/pkgs/development/python-modules/fints/default.nix
+++ b/pkgs/development/python-modules/fints/default.nix
@@ -1,4 +1,7 @@
-{ lib, buildPythonPackage, fetchFromGitHub, isPy27
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
 , bleach
 , mt-940
 , requests
@@ -10,7 +13,6 @@
 buildPythonPackage rec {
   version = "3.0.1";
   pname = "fints";
-  disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "raphaelm";
@@ -19,6 +21,14 @@ buildPythonPackage rec {
     sha256 = "sha256-P9+3QuB5c7WMjic2fSp8pwXrOUHIrLThvfodtbBXLMY=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "py310-compat.patch";
+      url = "https://github.com/raphaelm/python-fints/commit/901805f1c0a0a4785db0abba7ff770fb97e095a2.patch";
+      hash = "sha256-v5vzYyKMoNu6LrU8WNOSEJiLKEmUYD3giz/wiF/xReo=";
+    })
+  ];
+
   propagatedBuildInputs = [ requests mt-940 sepaxml bleach ];
 
   checkInputs = [ pytestCheckHook pytest-mock ];
