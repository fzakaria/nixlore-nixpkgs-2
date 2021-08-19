From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pelican: 4.5.4 -> 4.6.0
Date: Thu, 19 Aug 2021 11:04:28 +0000
Message-ID: <134787.patch.601377ea35ee@nixpkgs.nixlore.dev>
In-Reply-To: <134787@nixpkgs.nixlore.dev>
References: <134787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134787/commits/601377ea35ee1b38781c7571ead6fed93613461d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pelican/default.nix        | 93 +++++++++++++------
 1 file changed, 65 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index 5419407d610e..3810f2d89976 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -1,20 +1,42 @@
-{ lib, buildPythonPackage, fetchFromGitHub, isPy27
-, glibcLocales, git
-, mock, nose, markdown, lxml, typogrify
-, jinja2, pygments, docutils, pytz, unidecode, six, python-dateutil, feedgenerator
-, blinker, pillow, beautifulsoup4, markupsafe, pandoc }:
+{ lib
+, beautifulsoup4
+, blinker
+, buildPythonPackage
+, docutils
+, feedgenerator
+, fetchFromGitHub
+, git
+, glibcLocales
+, isPy27
+, jinja2
+, lxml
+, markdown
+, markupsafe
+, mock
+, pytestCheckHook
+, pandoc
+, pillow
+, pygments
+, python-dateutil
+, pythonOlder
+, pytz
+, rich
+, pytest-xdist
+, six
+, typogrify
+, unidecode
+}:
 
 buildPythonPackage rec {
   pname = "pelican";
-  version = "4.5.4";
-
-  disabled = isPy27;
+  version = "4.6.0";
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "getpelican";
-    repo = "pelican";
+    repo = pname;
     rev = version;
-    sha256 = "08l8kk3c7ca1znxmgdmfgzn28dzjcziwflzq80fn9zigqj0y7fi8";
+    sha256 = "10a0dl8aw1vhyz8nangcd3cqwpa2axmqrr04c1k390qlnd3lr8yc";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     extraPostFetch = ''
@@ -22,18 +44,6 @@ buildPythonPackage rec {
     '';
   };
 
-  doCheck = true;
-
-  # Exclude custom locale test, which files were removed above to fix the source checksum
-  checkPhase = ''
-    nosetests -s \
-      --exclude=test_basic_generation_works \
-      --exclude=test_custom_generation_works \
-      --exclude=test_custom_locale_generation_works \
-      --exclude=test_log_filter \
-      pelican
-  '';
-
   buildInputs = [
     glibcLocales
     pandoc
@@ -44,21 +54,46 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    jinja2 pygments docutils pytz unidecode six python-dateutil feedgenerator
-    blinker pillow beautifulsoup4 markupsafe lxml
+    beautifulsoup4
+    blinker
+    docutils
+    feedgenerator
+    jinja2
+    lxml
+    markupsafe
+    pillow
+    pygments
+    python-dateutil
+    pytz
+    rich
+    six
+    unidecode
   ];
 
   checkInputs = [
-    nose
+    pytest-xdist
+    pytestCheckHook
     pandoc
   ];
 
-  postPatch= ''
+  postPatch = ''
     substituteInPlace pelican/tests/test_pelican.py \
       --replace "'git'" "'${git}/bin/git'"
   '';
 
-  LC_ALL="en_US.UTF-8";
+  pytestFlagsArray = [
+    # DeprecationWarning: 'jinja2.Markup' is deprecated and...
+    "-W ignore::DeprecationWarning"
+  ];
+
+  disabledTests = [
+    # AssertionError
+    "test_basic_generation_works"
+    "test_custom_generation_works"
+    "test_custom_locale_generation_works"
+  ];
+
+  LC_ALL = "en_US.UTF-8";
 
   # We only want to patch shebangs in /bin, and not those
   # of the project scripts that are created by Pelican.
@@ -69,8 +104,10 @@ buildPythonPackage rec {
     patchShebangs $out/bin
   '';
 
+  pythonImportsCheck = [ "pelican" ];
+
   meta = with lib; {
-    description = "A tool to generate a static blog from reStructuredText or Markdown input files";
+    description = "Static site generator that requires no database or server-side logic";
     homepage = "http://getpelican.com/";
     license = licenses.agpl3;
     maintainers = with maintainers; [ offline prikhi ];
