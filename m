From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdm-pep517: add 'setuptools' test depend
Date: Wed, 14 Sep 2022 20:53:48 +0000
Message-ID: <191230.patch.e04d1ff7a96a@nixpkgs.nixlore.dev>
In-Reply-To: <191230@nixpkgs.nixlore.dev>
References: <191230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191230/commits/e04d1ff7a96a06e4e1c3d6d5ec29f34ca003da82
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/185815 exposed missing
`setuptools` test dependency in `staging`:

    ----------------------------- Captured stderr call -----------------------------
    Traceback (most recent call last):
      File "/build/pdm-pep517-1.0.4/tests/fixtures/projects/demo-cextension-in-src/setup.py", line 3, in <module>
        from setuptools import setup
    ModuleNotFoundError: No module named 'setuptools'
    =========================== short test summary info ============================
    FAILED tests/test_api.py::test_build_with_cextension - pdm.pep517.exceptions....
    FAILED tests/test_api.py::test_build_with_cextension_in_src - pdm.pep517.exce...

The change adds `setuptools` as a check dependency.
---
 pkgs/development/python-modules/pdm-pep517/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pdm-pep517/default.nix b/pkgs/development/python-modules/pdm-pep517/default.nix
index 4c05afe0fbd2..4d16bcca780f 100644
--- a/pkgs/development/python-modules/pdm-pep517/default.nix
+++ b/pkgs/development/python-modules/pdm-pep517/default.nix
@@ -4,6 +4,7 @@
 , fetchPypi
 , git
 , pytestCheckHook
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -25,6 +26,7 @@ buildPythonPackage rec {
   '';
 
   checkInputs = [
+    setuptools
     pytestCheckHook
     git
   ];
