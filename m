From: "Jan Vogt" <jan@noreply.vogts.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix weasyprint on darwin (x86_64 and aarch64)
Date: Wed, 16 Feb 2022 18:13:59 +0000
Message-ID: <160349.patch.d00ee7665b52@nixpkgs.nixlore.dev>
In-Reply-To: <160349@nixpkgs.nixlore.dev>
References: <160349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160349/commits/d00ee7665b52ad56f1db54575887c4f793bed723
X-GitHub-Login: janvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add FONTCONDIFONTCONFIG_FILE also for executable
- deactivate http_test due to permission denied in sandbox
- remove unused dependencies that caused build problems
- fix responses dependency by allowing local networking for tests
---
 .../python-modules/responses/default.nix      |  2 ++
 .../python-modules/weasyprint/default.nix     | 19 +++++++++----------
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
index 86e37419c72d..ce83b5685a7e 100644
--- a/pkgs/development/python-modules/responses/default.nix
+++ b/pkgs/development/python-modules/responses/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
     "responses"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Python module for mocking out the requests Python library";
     homepage = "https://github.com/getsentry/responses";
diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 27c7521cef86..c43eda378292 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -1,18 +1,16 @@
 { buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pytestCheckHook
 , brotli
-, cairosvg
 , flit-core
 , fonttools
 , pydyf
 , pyphen
 , cffi
-, cssselect
-, lxml
+, cssselect2
+, pillow
 , html5lib
-, tinycss
+, tinycss2
 , zopfli
 , glib
 , harfbuzz
@@ -45,7 +43,6 @@ buildPythonPackage rec {
       pangoft2 = "${pango.out}/lib/libpangoft2-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
       gobject = "${glib.out}/lib/libgobject-2.0${stdenv.hostPlatform.extensions.sharedLibrary}";
       pango = "${pango.out}/lib/libpango-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
-      pangocairo = "${pango.out}/lib/libpangocairo-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
       harfbuzz = "${harfbuzz.out}/lib/libharfbuzz${stdenv.hostPlatform.extensions.sharedLibrary}";
     })
   ];
@@ -56,16 +53,15 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     brotli
-    cairosvg
     cffi
-    cssselect
+    cssselect2
+    pillow
     fonttools
     html5lib
-    lxml
     flit-core
     pydyf
     pyphen
-    tinycss
+    tinycss2
     zopfli
   ];
 
@@ -80,10 +76,13 @@ buildPythonPackage rec {
     # sensitive to sandbox environments
     "test_tab_size"
     "test_tabulation_character"
+    "test_http"
   ];
 
   FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
+  makeWrapperArgs = [ "--set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf" ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace "--isort --flake8 --cov --no-cov-on-fail" ""
