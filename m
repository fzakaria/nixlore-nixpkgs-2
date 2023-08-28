From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/69] python310Packages.pytest-raisin: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:48 +0000
Message-ID: <251880.patch.bfa15f968dba@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/bfa15f968dbaa6a8016afc45a0780cc79b329457
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-raisin/default.nix         | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-raisin/default.nix b/pkgs/development/python-modules/pytest-raisin/default.nix
index 2b3860c93f946..fcfffb076b785 100644
--- a/pkgs/development/python-modules/pytest-raisin/default.nix
+++ b/pkgs/development/python-modules/pytest-raisin/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , flit-core
 , pytest
 }:
@@ -8,7 +9,7 @@
 buildPythonPackage rec {
   pname = "pytest-raisin";
   version = "0.4";
-  format = "flit";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "wimglenn";
@@ -17,6 +18,15 @@ buildPythonPackage rec {
     hash = "sha256-BI0SWy671DYDTPH4iO811ku6SzpH4ho7eQFUA8PmxW8=";
   };
 
+  patches = [
+    # https://github.com/wimglenn/pytest-raisin/pull/8
+    (fetchpatch {
+      name = "replace-flit-with-flit-core.patch";
+      url = "https://github.com/wimglenn/pytest-raisin/commit/3a4e4285e2c9b6610e3f9120c9eb2a52f83b0b86.patch";
+      hash = "sha256-9ZqzaIZ55Epn2DAm1FzT8fpp4fiDOolPfnXv9zQ/IEA=";
+    })
+  ];
+
   nativeBuildInputs = [
     flit-core
   ];
