From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] webkitgtk: hide WebKitWebProcess in the macOS Dock
Date: Mon, 07 Jun 2021 17:38:06 +0000
Message-ID: <126101.patch.b563847f7259@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101/commits/b563847f7259ce28cdb9d809cd9345700f0e2e98
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...bProcess-from-being-in-the-dock-or-p.patch | 51 +++++++++++++++++++
 .../libraries/webkitgtk/default.nix           |  4 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/libraries/webkitgtk/0001-Prevent-WebKitWebProcess-from-being-in-the-dock-or-p.patch

diff --git a/pkgs/development/libraries/webkitgtk/0001-Prevent-WebKitWebProcess-from-being-in-the-dock-or-p.patch b/pkgs/development/libraries/webkitgtk/0001-Prevent-WebKitWebProcess-from-being-in-the-dock-or-p.patch
new file mode 100644
index 000000000000..2e722f1ac82d
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/0001-Prevent-WebKitWebProcess-from-being-in-the-dock-or-p.patch
@@ -0,0 +1,51 @@
+--- a/Source/WebKit/PlatformGTK.cmake
++++ b/Source/WebKit/PlatformGTK.cmake
+@@ -32,6 +32,10 @@
+     "SourcesGTK.txt"
+ )
+ 
++find_library(APPKIT_FRAMEWORK NAMES AppKit)
++target_link_libraries(WebKit PRIVATE ${APPKIT_FRAMEWORK})
++list(APPEND WebKit_SOURCES WebProcess/gtk/NSApplicationActivationPolicy.mm)
++
+ if (NOT USE_GTK4)
+     list(APPEND WebKit_SOURCES
+         UIProcess/ViewGestureController.cpp
+--- a/Source/WebKit/WebProcess/gtk/WebProcessMainGtk.cpp
++++ b/Source/WebKit/WebProcess/gtk/WebProcessMainGtk.cpp
+@@ -31,6 +31,7 @@
+ #include "WebProcess.h"
+ #include <WebCore/GtkVersioning.h>
+ #include <libintl.h>
++#include "NSApplicationActivationPolicy.h"
+ 
+ #if PLATFORM(X11)
+ #include <X11/Xlib.h>
+@@ -64,6 +65,7 @@
+ 
+         bindtextdomain(GETTEXT_PACKAGE, LOCALEDIR);
+         bind_textdomain_codeset(GETTEXT_PACKAGE, "UTF-8");
++        SetActivationPolicyProhibited ();
+ 
+         return true;
+     }
+--- /dev/null
++++ b/Source/WebKit/WebProcess/gtk/NSApplicationActivationPolicy.h
+@@ -0,0 +1,4 @@
++
++// This is the C "trampoline" function that will be used
++// to invoke a specific Objective-C method FROM C++
++void SetActivationPolicyProhibited ();
+--- /dev/null
++++ b/Source/WebKit/WebProcess/gtk/NSApplicationActivationPolicy.mm
+@@ -0,0 +1,10 @@
++#include "config.h"
++#import "NSApplicationActivationPolicy.h"
++#import <AppKit/AppKit.h>
++
++// C "trampoline" function to invoke Objective-C method
++void SetActivationPolicyProhibited ()
++{
++    [NSApp setActivationPolicy: NSApplicationActivationPolicyProhibited];
++    return;
++}
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 5dd8a8520279..1da871f9cca2 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -107,6 +107,10 @@ stdenv.mkDerivation rec {
       sha256 = "sha256-78iP+T2vaIufO8TmIPO/tNDgmBgzlDzalklrOPrtUeo=";
       excludes = [ "Source/WebKit/ChangeLog" ];
     })
+
+    # hides webkit processes from the macOS Dock
+    # https://source.atlas.engineer/view/repository/macports-port
+    ./0001-Prevent-WebKitWebProcess-from-being-in-the-dock-or-p.patch
   ];
 
   preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
