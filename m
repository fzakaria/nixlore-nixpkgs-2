From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spyder: remove unneeded extra desktop file
Date: Fri, 13 Jan 2023 16:50:56 +0000
Message-ID: <210555.patch.740aaf18e26a@nixpkgs.nixlore.dev>
In-Reply-To: <210555@nixpkgs.nixlore.dev>
References: <210555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210555/commits/740aaf18e26a4cdf0775968abc96e264acc5b9a0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a desktop file in 2013 (commit
36c6a05fd974194139656f80a3c47f6613418fea) because upstream didn't
provide one at the time. Now upstream provide one so let's remove ours.

(cherry picked from commit 5b5929e33ace35e0367c095599e626e8fb845ab9)
---
 .../python-modules/spyder/default.nix            | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index 6a227d518b25..aeb053965a5e 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, makeDesktopItem
 , atomicwrites
 , chardet
 , cloudpickle
@@ -105,16 +104,6 @@ buildPythonPackage rec {
   # There is no test for spyder
   doCheck = false;
 
-  desktopItem = makeDesktopItem {
-    name = "Spyder";
-    exec = "spyder";
-    icon = "spyder";
-    comment = "Scientific Python Development Environment";
-    desktopName = "Spyder";
-    genericName = "Python IDE";
-    categories = [ "Development" "IDE" ];
-  };
-
   postPatch = ''
     # Remove dependency on pyqtwebengine
     # This is still part of the pyqt 5.11 version we have in nixpkgs
@@ -128,11 +117,6 @@ buildPythonPackage rec {
     # Add Python libs to env so Spyder subprocesses
     # created to run compute kernels don't fail with ImportErrors
     wrapProgram $out/bin/spyder --prefix PYTHONPATH : "$PYTHONPATH"
-
-    # Create desktop item
-    mkdir -p $out/share/icons
-    cp spyder/images/spyder.svg $out/share/icons
-    cp -r $desktopItem/share/applications/ $out/share
   '';
 
   dontWrapQtApps = true;
