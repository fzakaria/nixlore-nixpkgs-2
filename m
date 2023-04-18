From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsWithPackages: link info files from Emacs packages
Date: Tue, 18 Apr 2023 14:49:13 +0000
Message-ID: <226870.patch.47808af49502@nixpkgs.nixlore.dev>
In-Reply-To: <226870@nixpkgs.nixlore.dev>
References: <226870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226870/commits/47808af49502d1a0fbbdc6803d7b282917341abe
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commit, only info files from Emacs where present in the
"emacs-with-packages" derivation. With this commit, info files from
packages are also referenced.
---
 pkgs/applications/editors/emacs/generic.nix   |  7 +++++--
 .../editors/emacs/test/with-packages.nix      | 21 +++++++++++++++++++
 pkgs/build-support/emacs/wrapper.nix          | 12 +++++++++--
 3 files changed, 36 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/test/with-packages.nix

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 53043294539a..6ac31413099b 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -14,7 +14,7 @@
 , sigtool, jansson, harfbuzz, sqlite, nixosTests
 , recurseIntoAttrs, emacsPackagesFor
 , libgccjit, makeWrapper # native-comp params
-, fetchFromSavannah, fetchFromBitbucket
+, fetchFromSavannah, fetchFromBitbucket, callPackage
 
   # macOS dependencies for NS and macPort
 , AppKit, Carbon, Cocoa, IOKit, OSAKit, Quartz, QuartzCore, WebKit
@@ -253,7 +253,10 @@ in
     inherit nativeComp;
     treeSitter = withTreeSitter;
     pkgs = recurseIntoAttrs (emacsPackagesFor finalAttrs.finalPackage);
-    tests = { inherit (nixosTests) emacs-daemon; };
+    tests = {
+      inherit (nixosTests) emacs-daemon;
+      with-packages = callPackage ./test/with-packages.nix { };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/applications/editors/emacs/test/with-packages.nix b/pkgs/applications/editors/emacs/test/with-packages.nix
new file mode 100644
index 000000000000..61922105829f
--- /dev/null
+++ b/pkgs/applications/editors/emacs/test/with-packages.nix
@@ -0,0 +1,21 @@
+{ stdenv, emacs, ... }:
+
+let
+  # name of a package containing a .info file (bonus points if it has
+  # no/few dependencies):
+  emacsPackage = "dash";
+  infoFile = "${emacsPackage}.info";
+  emacsWithPackages =
+    emacs.pkgs.withPackages (epkgs: [ epkgs.${emacsPackage} ]);
+  testDirectory = "${emacsWithPackages}/share/info/";
+in stdenv.mkDerivation {
+  name = "emacs-with-packages-test";
+  buildCommand = ''
+    if ! [ -e ${testDirectory}/${infoFile} ]; then
+      echo "${infoFile} should have been in ${testDirectory} but wasn't"
+      exit 1
+    fi
+
+    touch $out
+  '';
+}
diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index a8358798a8fd..83df3e17a3a8 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -59,7 +59,7 @@ runCommand
   (appendToName "with-packages" emacs).name
   {
     nativeBuildInputs = [ emacs lndir makeWrapper ];
-    inherit emacs explicitRequires;
+    inherit emacs explicitRequires lndir;
 
     preferLocalBuild = true;
     allowSubstitutes = false;
@@ -114,6 +114,7 @@ runCommand
           done
         }
         mkdir -p $out/bin
+        mkdir -p $out/share/info
         mkdir -p $out/share/emacs/site-lisp
         ${optionalString nativeComp ''
           mkdir -p $out/share/emacs/native-lisp
@@ -141,6 +142,7 @@ runCommand
 
         linkEmacsPackage() {
           linkPath "$1" "bin" "bin"
+          linkPath "$1" "share/info" "share/info"
           linkPath "$1" "share/emacs/site-lisp" "share/emacs/site-lisp"
           ${optionalString nativeComp ''
             linkPath "$1" "share/emacs/native-lisp" "share/emacs/native-lisp"
@@ -240,7 +242,13 @@ runCommand
 
     mkdir -p $out/share
     # Link icons and desktop files into place
-    for dir in applications icons info man emacs; do
+    for dir in applications icons man emacs; do
       ln -s $emacs/share/$dir $out/share/$dir
     done
+
+    # Link info files from both Emacs and its packages:
+    mkdir $out/share/info
+    $lndir/bin/lndir -silent "$emacs/share/info" "$out/share/info"
+    $lndir/bin/lndir -silent "$deps/share/info" "$out/share/info"
+    unlink "$out/share/info/dir"
   ''
