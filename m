From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.hologram: pull patch to fix tests
Date: Mon, 24 Jul 2023 07:05:20 +0000
Message-ID: <245152.patch.f2325ea37f2e@nixpkgs.nixlore.dev>
In-Reply-To: <245152@nixpkgs.nixlore.dev>
References: <245152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245152/commits/f2325ea37f2e302a821177685ed4d1765e63762b
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests were failing due to dataclass changes in Python 3.11.
---
 .../python-modules/hologram/default.nix          | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hologram/default.nix b/pkgs/development/python-modules/hologram/default.nix
index aeec391e1cb3..005834fc99b8 100644
--- a/pkgs/development/python-modules/hologram/default.nix
+++ b/pkgs/development/python-modules/hologram/default.nix
@@ -1,11 +1,12 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonAtLeast
+, fetchpatch
 , jsonschema
 , pytestCheckHook
 , python-dateutil
 , setuptools
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -13,9 +14,6 @@ buildPythonPackage rec {
   version = "0.0.16";
   format = "pyproject";
 
-  # ValueError: mutable default <class 'tests.conftest.Point'> for field a is not allowed: use default_factory
-  disabled = pythonAtLeast "3.11";
-
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = pname;
@@ -23,8 +21,18 @@ buildPythonPackage rec {
     hash = "sha256-DboVCvByI8bTThamGBwSiQADGxIaEnTMmwmVI+4ARgc=";
   };
 
+  patches = [
+    # https://github.com/dbt-labs/hologram/pull/58
+    (fetchpatch {
+      name = "python3.11-test-compatibility.patch";
+      url = "https://github.com/dbt-labs/hologram/commit/84bbe862ef6a2fcc8b8ce85b5c9a006cc7dc1f66.patch";
+      hash = "sha256-t096jJDoKUPED4QHSfVjUMLtUJjWcqjblCtGR8moEJc=";
+    })
+  ];
+
   nativeBuildInputs = [
     setuptools
+    wheel
   ];
 
   propagatedBuildInputs = [
