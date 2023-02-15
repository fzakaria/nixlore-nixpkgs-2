From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 15 Feb 2023 09:36:28 +0000
Message-ID: <127902.c1431018852@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1431018852
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How and why would that patch fix it? Also, why does it require a new header when there's no header change?

Emacs seems to be running quite stably with it but executing any action on the menu bar causes an immediate crash.

Nixpkgs patch
```patch
diff --git a/pkgs/applications/editors/emacs/0002-mac-gui-loop-block-autorelease.patch b/pkgs/applications/editors/emacs/0002-mac-gui-loop-block-autorelease.patch
new file mode 100644
index 00000000000..4908a01ba07
--- /dev/null
+++ b/pkgs/applications/editors/emacs/0002-mac-gui-loop-block-autorelease.patch
@@ -0,0 +1,28 @@
+diff --git a/src/macappkit.m b/src/macappkit.m
+index babb3560c7..29b0ab3511 100644
+--- a/src/macappkit.m
++++ b/src/macappkit.m
+@@ -16145,9 +16145,9 @@ - (void)sound:(NSSound *)sound didFinishPlaying:(BOOL)finishedPlaying
+       dispatch_semaphore_wait (mac_gui_semaphore, DISPATCH_TIME_FOREVER);
+       block = [mac_gui_queue dequeue];
+       if (block)
+-	block ();
+-      dispatch_semaphore_signal (mac_lisp_semaphore);
++	block (); 
+       END_AUTORELEASE_POOL;
++      dispatch_semaphore_signal (mac_lisp_semaphore);
+     }
+   while (block);
+ }
+@@ -16161,9 +16161,9 @@ - (void)sound:(NSSound *)sound didFinishPlaying:(BOOL)finishedPlaying
+   dispatch_semaphore_wait (mac_gui_semaphore, DISPATCH_TIME_FOREVER);
+   block = [mac_gui_queue dequeue];
+   eassert (block);
+-  block ();
+-  dispatch_semaphore_signal (mac_lisp_semaphore);
++  block (); 
+   END_AUTORELEASE_POOL;
++  dispatch_semaphore_signal (mac_lisp_semaphore);
+ }
+ 
+ /* Ask execution of BLOCK to the GUI thread synchronously.  The
diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index feed7ba5b41..9d0f48be647 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -7,7 +7,7 @@
   , patches ? _: [ ]
   , macportVersion ? null
 }:
-{ stdenv, llvmPackages_6, lib, fetchurl, fetchpatch, substituteAll, ncurses, libXaw, libXpm
+{ stdenv, llvmPackages_14, lib, fetchurl, fetchpatch, substituteAll, ncurses, libXaw, libXpm
 , Xaw3d, libXcursor,  pkg-config, gettext, libXft, dbus, libpng, libjpeg, giflib
 , libtiff, librsvg, libwebp, gconf, libxml2, imagemagick, gnutls, libselinux
 , alsa-lib, cairo, acl, gpm, m17n_lib, libotf
@@ -17,7 +17,7 @@
 , fetchFromSavannah, fetchFromBitbucket
 
   # macOS dependencies for NS and macPort
-, AppKit, Carbon, Cocoa, IOKit, OSAKit, Quartz, QuartzCore, WebKit
+, AppKit, Carbon, Cocoa, IOKit, OSAKit, Quartz, QuartzCore, WebKit, UniformTypeIdentifiers
 , ImageCaptureCore, GSS, ImageIO # These may be optional
 
 , withX ? !stdenv.isDarwin && !withPgtk
@@ -60,7 +60,7 @@ assert withPgtk -> withGTK3 && !withX && gtk3 != null;
 assert withXwidgets -> withGTK3 && webkitgtk != null;
 
 
-let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation (lib.optionalAttrs nativeComp {
+let emacs = (if withMacport then llvmPackages_14.stdenv else stdenv).mkDerivation (lib.optionalAttrs nativeComp {
   NATIVE_FULL_AOT = "1";
   LIBRARY_PATH = "${lib.getLib stdenv.cc.libc}/lib";
 } // {
@@ -159,7 +159,7 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
     ++ lib.optionals (withX && withXwidgets) [ webkitgtk glib-networking ]
     ++ lib.optionals withNS [ AppKit GSS ImageIO ]
     ++ lib.optionals withMacport [
-      AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit
+      AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit UniformTypeIdentifiers
       # TODO are these optional?
       ImageCaptureCore GSS ImageIO
     ]
diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
index 9a30b2b5b40..48acfc4648b 100644
--- a/pkgs/applications/editors/emacs/macport.nix
+++ b/pkgs/applications/editors/emacs/macport.nix
@@ -3,4 +3,7 @@ import ./generic.nix rec {
   version = "28.2";
   macportVersion = "emacs-${version}-mac-9.1";
   sha256 = "sha256-Ne2jQ2nVLNiQmnkkOXVc5AkLVkTpm8pFC7VNY2gQjPE=";
+  patches = _: [
+    ./0002-mac-gui-loop-block-autorelease.patch
+  ];
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b538e2ad58e..700aa265a6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29060,7 +29060,7 @@ with pkgs;
     gconf = null;
 
     inherit (darwin.apple_sdk.frameworks)
-      AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit
+      AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit UniformTypeIdentifiers
       ImageCaptureCore GSS ImageIO;
     inherit (darwin) sigtool;
   };
```
