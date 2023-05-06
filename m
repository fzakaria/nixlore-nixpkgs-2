From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.apple_sdk_11_0: add missing Swift modules
Date: Sat, 06 May 2023 20:08:05 +0000
Message-ID: <230390.patch.2b7e4c0a0d1f@nixpkgs.nixlore.dev>
In-Reply-To: <230390@nixpkgs.nixlore.dev>
References: <230390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230390/commits/2b7e4c0a0d1f000846cfddc0f0b8114b7ac993aa
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-sdk-11.0/apple_sdk.nix       | 16 +++++++--
 .../darwin/apple-sdk-11.0/frameworks.nix      |  4 +++
 pkgs/os-specific/darwin/gen-frameworks.py     | 33 ++++++++++++++-----
 3 files changed, 42 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
index ca23af43229c..4a44242df8df 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
@@ -41,9 +41,11 @@ let
       nativeBuildInputs = [ buildPackages.darwin.rewrite-tbd ];
 
       installPhase = ''
-        mkdir -p $out/Library/Frameworks
-
-        cp -r ${MacOSX-SDK}${standardFrameworkPath name private} $out/Library/Frameworks
+        frameworkPath='${MacOSX-SDK}${standardFrameworkPath name private}'
+        if [[ -d "$frameworkPath" ]]; then
+          mkdir -p $out/Library/Frameworks
+          cp -r "$frameworkPath" $out/Library/Frameworks
+        fi
 
         if [[ -d ${MacOSX-SDK}/usr/lib/swift/${name}.swiftmodule ]]; then
           mkdir -p $out/lib/swift
@@ -246,6 +248,14 @@ in rec {
             $out/Library/Frameworks/System.framework/Versions/B/System.tbd
         '';
       });
+
+      Compression = lib.overrideDerivation super.Compression (drv: {
+        installPhase = drv.installPhase + ''
+          # Our libSystem derivation contains headers for this, but no tbds.
+          # To prevent a larger rebuild, package it here for now.
+          cp ${MacOSX-SDK}/usr/lib/libcompression.tbd $out/lib/
+        '';
+      });
     };
 
     # Merge extraDeps into generatedDeps.
diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
index fa6945f76718..b43939de49d3 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
@@ -13,6 +13,7 @@
   AddressBook                      = { inherit Carbon Cocoa CoreFoundation Foundation; };
   AppKit                           = { inherit ApplicationServices CloudKit CoreData CoreFoundation CoreGraphics CoreImage CoreLocation Foundation IOKit Metal OpenGL QuartzCore; };
   AppTrackingTransparency          = { inherit Foundation; };
+  AppleArchive                     = { inherit Compression System; };
   AppleScriptKit                   = {};
   AppleScriptObjC                  = { inherit Foundation; };
   ApplicationServices              = { inherit ColorSync CoreFoundation CoreGraphics CoreServices CoreText ImageIO; };
@@ -34,6 +35,7 @@
   Collaboration                    = { inherit AppKit CoreServices Foundation; };
   ColorSync                        = { inherit CoreFoundation; };
   Combine                          = {};
+  Compression                      = { inherit Foundation; };
   Contacts                         = { inherit CoreFoundation CoreGraphics Foundation IOKit; };
   ContactsUI                       = { inherit AppKit; };
   CoreAudio                        = { inherit CoreAudioTypes CoreFoundation; };
@@ -59,6 +61,7 @@
   CoreText                         = { inherit CoreFoundation CoreGraphics; };
   CoreVideo                        = { inherit ApplicationServices CoreFoundation CoreGraphics IOSurface Metal OpenGL; };
   CoreWLAN                         = { inherit Foundation IOKit; };
+  CreateML                         = { inherit AVFoundation Combine CoreAudio CoreFoundation CoreGraphics CoreImage CoreML CoreMedia CoreVideo Foundation IOKit ImageIO Metal MetalPerformanceShaders NaturalLanguage VideoToolbox Vision simd; };
   CryptoKit                        = { inherit CoreFoundation CoreGraphics Foundation IOKit LocalAuthentication Security; };
   CryptoTokenKit                   = { inherit CoreFoundation CoreGraphics Foundation IOKit Security; };
   DVDPlayback                      = { inherit ApplicationServices CoreFoundation Security; };
@@ -192,5 +195,6 @@
   WebKit                           = { inherit AppKit CloudKit CoreData CoreFoundation CoreGraphics CoreImage CoreLocation Foundation IOKit JavaScriptCore Metal OpenGL QuartzCore; };
   WidgetKit                        = { inherit Combine CoreFoundation CoreGraphics CoreVideo Foundation IOKit Intents Metal SwiftUI; };
   iTunesLibrary                    = { inherit Foundation; };
+  simd                             = {};
   vmnet                            = {};
 }
diff --git a/pkgs/os-specific/darwin/gen-frameworks.py b/pkgs/os-specific/darwin/gen-frameworks.py
index ec2a6c7c16ec..9aed85876855 100755
--- a/pkgs/os-specific/darwin/gen-frameworks.py
+++ b/pkgs/os-specific/darwin/gen-frameworks.py
@@ -16,7 +16,15 @@ import os
 import subprocess
 import sys
 
-ALLOWED_LIBS = ["simd"]
+# Frameworks to skip scanning.
+SKIP_FRAMEWORKS = set([
+    # Swift builtins.
+    "Swift", "SwiftOnoneSupport", "ObjectiveC",
+    # Part of libSystem.
+    "Darwin", "os", "Dispatch", "XPC",
+    # Packaged separately in swiftPackages.
+    "XCTest",
+])
 
 HEADER = """\
 # This file is generated by gen-frameworks.nix.
@@ -39,12 +47,22 @@ def name_from_ident(ident):
 
 
 def scan_sdk(sdk):
+    frameworks = set()
+
     # Find frameworks by scanning the SDK frameworks directory.
-    frameworks = [
-        framework.removesuffix(".framework")
-        for framework in os.listdir(f"{sdk}/System/Library/Frameworks")
-        if not framework.startswith("_")
-    ]
+    for entry in os.listdir(f"{sdk}/System/Library/Frameworks"):
+        if not entry.startswith("_") and entry.endswith(".framework"):
+            entry = entry.removesuffix(".framework")
+            frameworks.add(entry)
+
+    # Find Swift-only modules.
+    for entry in os.listdir(f"{sdk}/usr/lib/swift"):
+        if not entry.startswith("_") and entry.endswith(".swiftmodule"):
+            entry = entry.removesuffix(".swiftmodule")
+            if entry not in frameworks:
+                frameworks.add(entry)
+
+    frameworks = list(frameworks - SKIP_FRAMEWORKS)
     frameworks.sort()
 
     # Determine the longest name for padding output.
@@ -119,8 +137,7 @@ def scan_sdk(sdk):
 
         # Filter out modules that are not separate derivations.
         # Also filter out duplicates (when a Swift overlay imports the Clang module)
-        allowed = frameworks + ALLOWED_LIBS
-        deps = set([dep for dep in deps if dep in allowed])
+        deps = set([dep for dep in deps if dep in frameworks])
 
         # Filter out self-references. (Swift overlay importing Clang module.)
         if framework in deps:
