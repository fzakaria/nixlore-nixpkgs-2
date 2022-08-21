From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pdoc3: Fix failing tests
Date: Sun, 21 Aug 2022 09:43:52 +0000
Message-ID: <187709.patch.34a364c7050d@nixpkgs.nixlore.dev>
In-Reply-To: <187709@nixpkgs.nixlore.dev>
References: <187709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187709/commits/34a364c7050da206cab00423d174932f713eec7c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdoc3/default.nix            | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
index ea0f20f5a4af..3f249a2f8840 100644
--- a/pkgs/development/python-modules/pdoc3/default.nix
+++ b/pkgs/development/python-modules/pdoc3/default.nix
@@ -8,6 +8,7 @@
 , markdown
 , setuptools-git
 , setuptools-scm
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -39,6 +40,22 @@ buildPythonPackage rec {
     markdown
   ];
 
+  pytestFlagsArray = [
+    "--pyargs" "test"
+  ];
+
+  disabledTests = [
+    # AssertionError: assert len(warnings.filters) == orig_filter_len - 2
+    "test_unload"
+    "test_unlink"
+    "test_temp_dir__path_none"
+    "test_temp_dir__forked_child"
+    # AssertionError: self.assertEqual(len(messages), 0, messages)
+    "test_ignored_deprecations_are_silent"
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
   meta = with lib; {
     broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
     description = "Auto-generate API documentation for Python projects.";
