From: "Finn Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacMacport: fix aarch64-darwin
Date: Sat, 27 Nov 2021 15:43:04 +0000
Message-ID: <147603.patch.f2ced99ef8c3@nixpkgs.nixlore.dev>
In-Reply-To: <147603@nixpkgs.nixlore.dev>
References: <147603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147603/commits/f2ced99ef8c3ad863868d2a1f3d1e6dc2133ded6
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/codesign.patch | 11 +++++++++++
 pkgs/applications/editors/emacs/macport.nix    |  9 ++++++---
 pkgs/top-level/all-packages.nix                |  4 +++-
 3 files changed, 20 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/codesign.patch

diff --git a/pkgs/applications/editors/emacs/codesign.patch b/pkgs/applications/editors/emacs/codesign.patch
new file mode 100644
index 000000000000..bf55d39666b3
--- /dev/null
+++ b/pkgs/applications/editors/emacs/codesign.patch
@@ -0,0 +1,11 @@
+--- src/src/Makefile.in.orig	2021-11-27 15:38:14.424289798 +0100
++++ src/src/Makefile.in	2021-11-27 15:41:06.516685897 +0100
+@@ -804,6 +804,8 @@ $(lispsource)/loaddefs.el: $(VCSWITNESS)
+ ## files from loadup.el in source form.
+ 
+ bootstrap-emacs$(EXEEXT): temacs$(EXEEXT)
++	codesign -s - -f temacs
++	codesign -s - -f temacs$(EXEEXT)
+ 	$(MAKE) -C ../lisp update-subdirs
+ ifeq ($(DUMPING),unexec)
+ 	$(RUN_TEMACS) --batch $(BUILD_DETAILS) -l loadup --temacs=bootstrap
diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
index 867f7214d318..832713f23358 100644
--- a/pkgs/applications/editors/emacs/macport.nix
+++ b/pkgs/applications/editors/emacs/macport.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, ncurses, pkg-config, texinfo, libxml2, gnutls, gettext, autoconf, automake, jansson
-, AppKit, Carbon, Cocoa, IOKit, OSAKit, Quartz, QuartzCore, WebKit
+{ lib, stdenv, fetchurl, ncurses, pkg-config, texinfo, libxml2, gnutls, gettext, autoconf, automake, jansson, sigtool
+, AppKit, Carbon, Cocoa, IOKit, OSAKit, Quartz, QuartzCore, WebKit, UniformTypeIdentifiers
 , ImageCaptureCore, GSS, ImageIO # These may be optional
 }:
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ ncurses libxml2 gnutls texinfo gettext jansson
     AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit
     ImageCaptureCore GSS ImageIO   # may be optional
-  ];
+  ] ++ lib.optionals stdenv.isAarch64 [ UniformTypeIdentifiers sigtool ];
 
   postUnpack = ''
     mv $sourceRoot $name
@@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
     tar xfv $hiresSrc --strip 1 -C $sourceRoot
   '';
 
+  patches = lib.optional stdenv.isAarch64 ./codesign.patch;
+
   postPatch = ''
     patch -p1 < patch-mac
     substituteInPlace lisp/international/mule-cmds.el \
@@ -70,6 +72,7 @@ stdenv.mkDerivation rec {
     "--with-mac"
     "--with-modules"
     "--enable-mac-app=$$out/Applications"
+    #"--enable-mac-self-contained"
   ];
 
   CFLAGS = "-O3";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5ae544ba32c..07a8350d07cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25051,7 +25051,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks)
       AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit
       ImageCaptureCore GSS ImageIO;
-    stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
+    UniformTypeIdentifiers = if stdenv.isAarch64 then darwin.apple_sdk.frameworks.UniformTypeIdentifiers else null;
+    sigtool = if stdenv.isAarch64 then darwin.sigtool else null;
+    stdenv = if stdenv.cc.isClang then llvmPackages_12.stdenv else stdenv;
   };
 
   emacsPackagesFor = emacs: import ./emacs-packages.nix {
