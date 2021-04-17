From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] plover.dev: dev8 -> dev9
Date: Sat, 17 Apr 2021 12:17:01 +0000
Message-ID: <119702.patch.e9e1dc127de9@nixpkgs.nixlore.dev>
In-Reply-To: <119702@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702/commits/e9e1dc127de99f02b452e3051d400fe49939ed0a
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switch to fetchFromGitHub

and correct license
---
 pkgs/applications/misc/plover/default.nix | 35 +++++++++++++++--------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 05886a85bf0c..9a45933bfcd0 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -1,5 +1,8 @@
-{ lib, fetchurl, python27Packages, python36Packages, wmctrl,
-  qtbase, mkDerivationWith }:
+{ lib
+, fetchFromGitHub
+, python3Packages, python27Packages
+, wmctrl, qtbase, mkDerivationWith
+}:
 
 {
   stable = with python27Packages; buildPythonPackage rec {
@@ -12,9 +15,11 @@
       license     = licenses.gpl2;
     };
 
-    src = fetchurl {
-      url    = "https://github.com/openstenoproject/plover/archive/v${version}.tar.gz";
-      sha256 = "1hdg5491phx6svrxxsxp8v6n4b25y7y4wxw7x3bxlbyhaskgj53r";
+    src = fetchFromGitHub {
+      owner = "openstenoproject";
+      repo = "plover";
+      rev = "v${version}";
+      sha256 = "114rlxvq471fyifwcdcgdad79ak7q3w2lk8z9nqhz1i9fg05721c";
     };
 
     nativeBuildInputs     = [ setuptools_scm ];
@@ -24,19 +29,21 @@
     ];
   };
 
-  dev = with python36Packages; mkDerivationWith buildPythonPackage rec {
+  dev = with python3Packages; mkDerivationWith buildPythonPackage rec {
     pname = "plover";
-    version = "4.0.0.dev8";
+    version = "4.0.0.dev9";
 
     meta = with lib; {
       description = "OpenSteno Plover stenography software";
       maintainers = with maintainers; [ twey kovirobi ];
-      license     = licenses.gpl2;
+      license     = licenses.gpl2Plus;
     };
 
-    src = fetchurl {
-      url    = "https://github.com/openstenoproject/plover/archive/v${version}.tar.gz";
-      sha256 = "1wxkmik1zyw5gqig5r0cas5v6f5408fbnximzw610rdisqy09rxp";
+    src = fetchFromGitHub {
+      owner = "openstenoproject";
+      repo = "plover";
+      rev = "54dbcf4ea73cc1ecc1d7c70dbe7bdb13f055d101";
+      sha256 = "1jm6rajlh8nm1b1331pyvp20vxxfwi4nb8wgqlkznf0kkdvfa78a";
     };
 
     # I'm not sure why we don't find PyQt5 here but there's a similar
@@ -44,7 +51,11 @@
     postPatch = "sed -i /PyQt5/d setup.cfg";
 
     checkInputs           = [ pytest mock ];
-    propagatedBuildInputs = [ Babel pyqt5 xlib pyserial appdirs wcwidth setuptools ];
+    propagatedBuildInputs = [
+      Babel pyqt5 xlib pyserial
+      appdirs wcwidth setuptools
+      certifi
+    ];
 
     dontWrapQtApps = true;
 
