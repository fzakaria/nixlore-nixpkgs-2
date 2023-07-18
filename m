From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep: remove `rec` to support `overrideScope'`
Date: Tue, 18 Jul 2023 01:27:03 +0000
Message-ID: <244083.patch.b8fd43e95630@nixpkgs.nixlore.dev>
In-Reply-To: <244083@nixpkgs.nixlore.dev>
References: <244083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244083/commits/b8fd43e95630917be544dfd466bcbd9f6b60a486
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this way if a user overrides a member of this scope, all dependents of
the overriden package get that overriden package as input instead of the
non-overriden version.
---
 pkgs/desktops/gnustep/default.nix | 37 +++++++++++++++----------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/desktops/gnustep/default.nix b/pkgs/desktops/gnustep/default.nix
index 53040ace672d..91c3fa7e5668 100644
--- a/pkgs/desktops/gnustep/default.nix
+++ b/pkgs/desktops/gnustep/default.nix
@@ -1,26 +1,25 @@
-{ newScope
-, llvmPackages
+{
+  lib,
+  llvmPackages,
+  newScope,
 }:
 
-let
-  callPackage = newScope self;
-
-  self = {
+lib.makeScope newScope (
+  self: with self; {
     stdenv = llvmPackages.stdenv;
 
-    wrapGNUstepAppsHook = callPackage ./wrapGNUstepAppsHook.nix {};
-
-    make = callPackage ./make {};
+    wrapGNUstepAppsHook = callPackage ./wrapGNUstepAppsHook.nix { };
 
-    libobjc = callPackage ./libobjc2 {};
-    base = callPackage ./base {};
-    back = callPackage ./back {};
-    gui = callPackage ./gui {};
+    make = callPackage ./make { };
 
-    gorm = callPackage ./gorm {};
-    projectcenter = callPackage ./projectcenter {};
-    system_preferences = callPackage ./systempreferences {};
-    gworkspace = callPackage ./gworkspace {};
-  };
+    libobjc = callPackage ./libobjc2 { };
+    base = callPackage ./base { };
+    back = callPackage ./back { };
+    gui = callPackage ./gui { };
 
-in self
+    gorm = callPackage ./gorm { };
+    projectcenter = callPackage ./projectcenter { };
+    system_preferences = callPackage ./systempreferences { };
+    gworkspace = callPackage ./gworkspace { };
+  }
+)
