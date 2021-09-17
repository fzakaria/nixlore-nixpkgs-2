From: "npajkovsky" <npajkovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Fri, 17 Sep 2021 16:53:32 +0000
Message-ID: <127902.c921941925@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-921941925
X-GitHub-Login: npajkovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch below fix the build issue on `aarch64-darwin`. The terminal emacs binary works like charm, but it's very
different  story for `Emacs.app`, because it segfaults

```
> % ~/.nix-profile/Applications/Emacs.app/Contents/MacOS/Emacs -Q
Fatal error 11: Segmentation fault
Backtrace:
0   Emacs                               0x0000000104fac34c deliver_thread_signal + 60
1   Emacs                               0x0000000104faacf8 seed_random + 0
2   Emacs                               0x0000000104fac3c8 handle_sigsegv + 64
3   libsystem_platform.dylib            0x000000018b656c44 _sigtramp + 56
4   libobjc.A.dylib                     0x000000018b4c680c _ZN19AutoreleasePoolPage12releaseUntilEPP11objc_object + 204
5   libobjc.A.dylib                     0x000000018b4a4e0c objc_autoreleasePoolPop + 212
6   Emacs                               0x00000001050d937c mac_gui_loop + 92
7   Emacs                               0x00000001050d92a8 main + 1116
8   libdyld.dylib                       0x000000018b629430 start + 4
```

This is were I can help more.

```
pkgs/applications/editors/emacs/macport.nix | 12 +++++++++---
 pkgs/top-level/all-packages.nix             |  5 +++--
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
index 8c395219aeb3..358890960870 100644
--- a/pkgs/applications/editors/emacs/macport.nix
+++ b/pkgs/applications/editors/emacs/macport.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, ncurses, pkg-config, texinfo, libxml2, gnutls, gettext, autoconf, automake, jansson
-, AppKit, Carbon, Cocoa, IOKit, OSAKit, Quartz, QuartzCore, WebKit
+{ lib, stdenv, fetchurl, fetchpatch, ncurses, pkg-config, texinfo, libxml2, gnutls, gettext, autoconf, automake, jansson
+, AppKit, Carbon, Cocoa, IOKit, OSAKit, Quartz, QuartzCore, WebKit, UniformTypeIdentifiers, sigtool
 , ImageCaptureCore, GSS, ImageIO # These may be optional
 }:

@@ -26,12 +26,18 @@ stdenv.mkDerivation rec {
     sha256 = "0f2wzdw2a3ac581322b2y79rlj3c9f33ddrq9allj97r1si6v5xk";
   };

+  patches = fetchpatch {
+      name = "fix-aarch64-darwin-triplet.patch";
+      url = "https://git.savannah.gnu.org/cgit/emacs.git/patch/?id=a88f63500e475f842e5fbdd9abba4ce122cdb082";
+      sha256 = "sha256-RF9b5PojFUAjh2TDUW4+HaWveV30Spy1iAXhaWf1ZVg=";
+  };
+
   enableParallelBuilding = true;

   nativeBuildInputs = [ pkg-config autoconf automake ];

   buildInputs = [ ncurses libxml2 gnutls texinfo gettext jansson
-    AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit
+    AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit UniformTypeIdentifiers sigtool
     ImageCaptureCore GSS ImageIO   # may be optional
   ];

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01c955087234..7aa55b682447 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23899,9 +23899,10 @@ with pkgs;

   emacsMacport = callPackage ../applications/editors/emacs/macport.nix {
     inherit (darwin.apple_sdk.frameworks)
-      AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit
+      AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit UniformTypeIdentifiers
       ImageCaptureCore GSS ImageIO;
-    stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
+    inherit (darwin) sigtool;
+    stdenv = if stdenv.cc.isClang then llvmPackages_11.stdenv else stdenv;
   };

   emacsPackagesFor = emacs: import ./emacs-packages.nix {
```
