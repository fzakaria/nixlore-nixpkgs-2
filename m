From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.diff-cover: update check section
Date: Mon, 22 Aug 2022 09:47:38 +0000
Message-ID: <187844.patch.ba6cf1cc5dfc@nixpkgs.nixlore.dev>
In-Reply-To: <187844@nixpkgs.nixlore.dev>
References: <187844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187844/commits/ba6cf1cc5dfc0e76ea95a2e46fd4a62e8ee9dc28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/diff-cover/default.nix        | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/diff-cover/default.nix b/pkgs/development/python-modules/diff-cover/default.nix
index 2b50dc97fb1e..2b3cab9952b0 100644
--- a/pkgs/development/python-modules/diff-cover/default.nix
+++ b/pkgs/development/python-modules/diff-cover/default.nix
@@ -50,20 +50,8 @@ buildPythonPackage rec {
   disabledTests = [
     # Tests check for flake8
     "file_does_not_exist"
-    # AssertionError: assert '.c { color:...
-    "test_style_defs"
-    # uses pytest.approx in a boolean context, which is unsupported since pytest7
-    "test_percent_covered"
-    # assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
-    "test_html_with_external_css"
-    # assert '<table class...</tr></table>' == '<div class=".../table></div>'
-    "test_format"
-    "test_format_with_invalid_violation_lines"
-    "test_no_filename_ext"
-    "test_unicode"
-    "test_load_snippets_html"
-    "test_load_utf8_snippets"
-    "test_load_declared_arabic"
+    # Comparing console output doesn't work reliable
+    "console"
   ];
 
   pythonImportsCheck = [
