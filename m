From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-section-index: 0.3.10 -> 0.3.12
Date: Tue, 10 Nov 2026 15:42:37 +0000
Message-ID: <586193.patch.91b8e5eb683e@nixpkgs.nixlore.dev>
In-Reply-To: <586193@nixpkgs.nixlore.dev>
References: <586193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586193/commits/91b8e5eb683ee74a8873c4ede12aadf32646229d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-section-index/default.nix               | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-section-index/default.nix b/pkgs/development/python-modules/mkdocs-section-index/default.nix
index c077554302c2..4431fe3ffe51 100644
--- a/pkgs/development/python-modules/mkdocs-section-index/default.nix
+++ b/pkgs/development/python-modules/mkdocs-section-index/default.nix
@@ -1,9 +1,17 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # Build system
   hatchling,
+
+  # Dependencies
   mkdocs,
+  properdocs,
+
+  # Tests
   pytestCheckHook,
   mechanicalsoup,
   testfixtures,
@@ -13,14 +21,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-section-index";
-  version = "0.3.10";
+  version = "0.3.12";
   pyproject = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "oprypin";
     repo = "mkdocs-section-index";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cw/a17xliK68vStC20f+IHI3nQl1/s/lIIj1tyQJti0=";
+    hash = "sha256-gQ3hOEwds8isv96J3dp9iTPJ737z0z8R7Cgxa71tjXw=";
   };
 
   build-system = [
@@ -29,6 +38,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     mkdocs
+    properdocs
   ];
 
   pythonImportsCheck = [
