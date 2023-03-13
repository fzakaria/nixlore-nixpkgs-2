From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsi686Linux.python3Packages.rdflib: disable test failing on 32-bit systems
Date: Mon, 13 Mar 2023 08:26:10 +0000
Message-ID: <220960.patch.9eb0d81fd33c@nixpkgs.nixlore.dev>
In-Reply-To: <220960@nixpkgs.nixlore.dev>
References: <220960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220960/commits/9eb0d81fd33c5bb4fb6b427b63aa0b8043965f14
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change test fails due to too short hash length as:

    =========================== short test summary info ============================
    FAILED test/test_extras/test_infixowl/test_restriction.py::test_restriction_str_and_hash - AssertionError: assert 9 > 17
    = 1 failed, 6343 passed, 72 skipped, 304 deselected, 373 xfailed, 2 xpassed, 130 warnings in 54.86s =
---
 pkgs/development/python-modules/rdflib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rdflib/default.nix b/pkgs/development/python-modules/rdflib/default.nix
index 208f3ae1278b..a7637338b1d0 100644
--- a/pkgs/development/python-modules/rdflib/default.nix
+++ b/pkgs/development/python-modules/rdflib/default.nix
@@ -64,6 +64,9 @@ buildPythonPackage rec {
     # requires network access
     "--deselect=rdflib/__init__.py::rdflib"
     "--deselect=test/jsonld/test_onedotone.py::test_suite"
+    # assumes 64-bit hash length, fails on pkgsi686Linux.python3Packages.rdflib:
+    #   https://github.com/RDFLib/rdflib/issues/2275
+    "--deselect=test/test_extras/test_infixowl/test_restriction.py::test_restriction_str_and_hash"
   ];
 
   disabledTests = [
