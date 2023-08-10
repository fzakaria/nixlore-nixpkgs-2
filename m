From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python310Packages.resampy: relax numba version
Date: Thu, 10 Aug 2023 08:12:30 +0000
Message-ID: <248314.patch.878758fe888d@nixpkgs.nixlore.dev>
In-Reply-To: <248314@nixpkgs.nixlore.dev>
References: <248314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248314/commits/878758fe888d4a3922358754eddfafcaff7fe460
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/resampy/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/resampy/default.nix b/pkgs/development/python-modules/resampy/default.nix
index f9827dca48d6..edc7c95a314b 100644
--- a/pkgs/development/python-modules/resampy/default.nix
+++ b/pkgs/development/python-modules/resampy/default.nix
@@ -6,6 +6,7 @@
 , numpy
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
 , scipy
 }:
 
@@ -23,12 +24,22 @@ buildPythonPackage rec {
     hash = "sha256-t5I7NJmIeV0uucPyvR+UJ24NK7fIzYlNJ8bECkbvdjI=";
   };
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
     numpy
     cython
     numba
   ];
 
+  pythonRelaxDeps = [
+    # the version of numba may not be set correctly until the next release, 0.58
+    # see the comment of https://github.com/NixOS/nixpkgs/pull/247678
+    "numba"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     scipy
