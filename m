From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] Revert "python3Packages.scikit-build-core: skip test that doesn't work with our ninja stub"
Date: Tue, 22 Aug 2023 15:00:34 +0000
Message-ID: <250778.patch.ed89997775d0@nixpkgs.nixlore.dev>
In-Reply-To: <250778@nixpkgs.nixlore.dev>
References: <250778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250778/commits/ed89997775d0e418e582e8eabbe121e7169c602a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bb4a69c2ad0c72965de60d1459ec7b193749d15c.
---
 .../python-modules/scikit-build-core/default.nix            | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
index 75ffb11598ec0..b1fb11573eb7a 100644
--- a/pkgs/development/python-modules/scikit-build-core/default.nix
+++ b/pkgs/development/python-modules/scikit-build-core/default.nix
@@ -78,12 +78,6 @@ buildPythonPackage rec {
     "tests/test_setuptools_pep518.py"
   ];
 
-  # Tries to access ninja.__version__ which our stub doesn't have.
-  # FIXME: remove for next cycle
-  disabledTests = [
-    "test_get_ninja_programs_cmake_module"
-  ];
-
   pythonImportsCheck = [
     "scikit_build_core"
   ];
