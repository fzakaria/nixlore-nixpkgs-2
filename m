From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin.apple_sdk.frameworks: add required dependencies
Date: Fri, 09 Apr 2021 14:44:07 +0000
Message-ID: <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
In-Reply-To: <118906@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906/commits/0a729b1b371e00f0dfaf47c15a80eaa3ddd1603f
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These frameworks tend to themselves include other framework headers; in general
most software expects to see all of them at once, since they're all part of the
macOS SDK.

This commit adds the dependencies required to resolve all of the top-level
framework headers (which appears to be a decent heuristic for those which are
intended to be included). It also introduces a second-layer mechanism by which
the frameworks are checked to ensure that all dependencies are correctly
listed, as well as to bring in dependencies which would not otherwise be
possible due to circular dependencies.
---
 pkgs/os-specific/darwin/apple-sdk/default.nix |  81 +++++++--
 .../apple-sdk/frameworks-runtime-deps.nix     |  33 ++++
 .../darwin/apple-sdk/frameworks.nix           | 156 +++++++++---------
 3 files changed, 178 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/apple-sdk/frameworks-runtime-deps.nix

diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
index 490f1351632c..5023b0316d06 100644
--- a/pkgs/os-specific/darwin/apple-sdk/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/default.nix
@@ -79,6 +79,35 @@ let
     done
   '';
 
+  checkFramework = name: framework: let
+    frameworkExtraInputs = lib.optionalAttrs (frameworksRuntimeDeps ? ${framework.frameworkName}) frameworksRuntimeDeps.${framework.frameworkName};
+    checkHeaders = {
+      # NetworkExtension has a single well-defined entrypoint that is required.
+      NetworkExtension = [ "NetworkExtension.h" ];
+    };
+    frameworkCheckHeaders = lib.optionals (checkHeaders ? ${framework.frameworkName}) checkHeaders.${framework.frameworkName};
+  in stdenv.mkDerivation rec {
+    name = "apple-framework-${framework.frameworkName}";
+
+    propagatedBuildInputs = [ framework ] ++ builtins.attrValues frameworkExtraInputs;
+
+    dontUnpack = true;
+    dontBuild = true;
+    installPhase = "mkdir $out";
+
+    headersDir = "${framework}/Library/Frameworks/${framework.frameworkName}.framework/Headers/";
+    headers = builtins.map (h: "${headersDir}${h}") frameworkCheckHeaders;
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      # Verify that the headers make sense - we should be able to find all the header files.
+      if [[ -z "$headers" ]]; then
+        headers="$(test -d "$headersDir" && find "$headersDir" -name '*.h' -type f -maxdepth 1 || exit 0)"
+      fi
+      test -z "$headers" || $CC -iframework ${framework}/Library/Frameworks -E -x objective-c-header $headers >/dev/null
+    '';
+  };
+
   framework = name: deps: stdenv.mkDerivation {
     name = "apple-framework-${name}";
 
@@ -182,6 +211,7 @@ let
       "/System/Library/Frameworks/${name}.framework/${name}"
     ];
 
+    passthru.frameworkName = name;
     meta = with lib; {
       description = "Apple SDK framework ${name}";
       maintainers = with maintainers; [ copumpkin ];
@@ -198,7 +228,7 @@ let
       cp -r ${darwin-stubs}/System/Library/${lib.optionalString private "Private"}Frameworks/${name}.framework \
         $out/Library/Frameworks
 
-      cd $out/Library/Frameworks/${name}.framework
+      pushd $out/Library/Frameworks/${name}.framework
 
       versions=(./Versions/*)
       if [ "''${#versions[@]}" != 1 ]; then
@@ -211,12 +241,12 @@ let
       ln -s "$current" Versions/Current
       ln -s Versions/Current/* .
 
-      # NOTE there's no re-export checking here, this is probably wrong
-
+      popd
       ${fixAndCheckReexports name deps}
     '';
+    passthru.frameworkName = name;
   };
-in rec {
+
   libs = {
     xpc = stdenv.mkDerivation {
       name   = "apple-lib-xpc";
@@ -231,6 +261,18 @@ in rec {
       '';
     };
 
+    simd = stdenv.mkDerivation {
+      name   = "apple-lib-simd";
+      dontUnpack = true;
+
+      installPhase = ''
+        mkdir -p $out/include
+        pushd $out/include >/dev/null
+        cp -r "${lib.getDev sdk}/include/simd" $out/include/simd
+        popd >/dev/null
+      '';
+    };
+
     Xplugin = stdenv.mkDerivation {
       name   = "apple-lib-Xplugin";
       dontUnpack = true;
@@ -320,10 +362,17 @@ in rec {
       '';
     });
 
-    MetalKit = lib.overrideDerivation super.MetalKit (drv: {
+    LDAP = lib.overrideDerivation super.LDAP (drv: {
+      installPhase = drv.installPhase + ''
+        mkdir -p $out/include
+        cp ${lib.getDev sdk}/include/{ldap,lber,lber_types,ldap_cdefs,ldap_features}.h $out/include/
+      '';
+    });
+
+    Tcl = lib.overrideDerivation super.Tcl (drv: {
       installPhase = drv.installPhase + ''
-        mkdir -p $out/include/simd
-        cp ${lib.getDev sdk}/include/simd/*.h $out/include/simd/
+        mkdir -p $out/include
+        ln -sf $out/Library/Frameworks/Tcl.framework/Versions/*/Headers/tcl{,Decls,PlatDecls,TomMathDecls}.h $out/include
       '';
     });
 
@@ -335,16 +384,20 @@ in rec {
     });
 
     GameCenter = tbdOnlyFramework "GameCenter" {
-      deps = { inherit (frameworks) GameCenterFoundation GameCenterUI; };
+      deps = { inherit (uncheckedFrameworks) GameCenterFoundation GameCenterUI; };
     };
   } // lib.genAttrs [ "ContactsPersistence" "UIFoundation" "SkyLight" "UIFoundation" "Network" "GameCenterFoundation" "GameCenterUI" ] (x: tbdOnlyFramework x {});
 
-  bareFrameworks = lib.mapAttrs framework (import ./frameworks.nix {
-    inherit frameworks libs;
+  frameworksArgs = {
+    inherit libs;
+    frameworks = uncheckedFrameworks;
     inherit (pkgs.darwin) libobjc;
-  });
-
-  frameworks = bareFrameworks // overrides bareFrameworks;
+  };
 
-  inherit sdk;
+  bareFrameworks = lib.mapAttrs framework (import ./frameworks.nix frameworksArgs);
+  uncheckedFrameworks = bareFrameworks // overrides bareFrameworks;
+  frameworksRuntimeDeps = import ./frameworks-runtime-deps.nix frameworksArgs;
+  frameworks = lib.mapAttrs checkFramework uncheckedFrameworks;
+in rec {
+  inherit libs frameworks sdk;
 }
diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks-runtime-deps.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks-runtime-deps.nix
new file mode 100644
index 000000000000..b79465b2a014
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks-runtime-deps.nix
@@ -0,0 +1,33 @@
+# Some frameworks have recursive dependencies - e.g. CoreData depends on
+# Foundation depends on ApplicationServices depends on CoreServices depends on
+# CoreData.
+#
+# To work around that, we have two levels of dependency structure; the
+# lower-level, and the upper-level.
+#
+# This file defines the upper-level. Note that propagated build dependencies
+# won't work properly here: listing deps here will mean that you will need to
+# include it for every child as well.
+#
+# You should _not_ add new entries to this file unless required to break a
+# dependency loop.
+
+{ frameworks, libs, libobjc, }:
+
+with frameworks; with libs; {
+  # Frameworks which are dependencies of Foundation.
+  CoreBluetooth      = { inherit Foundation; };
+  CoreData           = { inherit Foundation; };
+  CoreWLAN           = { inherit Foundation; };
+  IOBluetooth        = { inherit Foundation; };
+  IOSurface          = { inherit Foundation; };
+  OpenDirectory      = { inherit Foundation; };
+  SecurityFoundation = { inherit Foundation; };
+
+  # Frameworks which are dependencies of Cocoa (but need it).
+  AudioToolbox       = { inherit Cocoa; };
+  AudioUnit          = { inherit Cocoa; };
+
+  # Misc others.
+  Accelerate         = { inherit CoreGraphics CoreVideo; };
+}
diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 541c68ebe685..478b4d197db7 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -7,136 +7,136 @@
 with frameworks; with libs; {
   AGL                     = { inherit Carbon OpenGL; };
   AVFoundation            = { inherit ApplicationServices CoreGraphics CoreMedia MediaToolbox; };
-  AVKit                   = {};
-  Accounts                = {};
-  AddressBook             = { inherit libobjc Carbon ContactsPersistence; };
+  AVKit                   = { inherit AppKit; };
+  Accounts                = { inherit Foundation; };
+  AddressBook             = { inherit Carbon Cocoa ContactsPersistence libobjc; };
   AppKit                  = { inherit ApplicationServices AudioToolbox AudioUnit Foundation QuartzCore UIFoundation; };
-  AppKitScripting         = {};
-  AppleScriptKit          = {};
-  AppleScriptObjC         = {};
-  AudioToolbox            = { inherit CoreAudio CoreMIDI; };
+  AppKitScripting         = { inherit AppKit Scripting; };
+  AppleScriptKit          = { inherit Cocoa; };
+  AppleScriptObjC         = { inherit Foundation; };
+  AudioToolbox            = { inherit Carbon CoreAudio CoreMIDI Foundation; };
   AudioUnit               = { inherit AudioToolbox Carbon CoreAudio; };
   AudioVideoBridging      = { inherit Foundation; };
-  Automator               = {};
-  CFNetwork               = {};
-  CalendarStore           = {};
-  CloudKit                = {};
+  Automator               = { inherit Foundation OSAKit; };
+  CFNetwork               = { inherit libobjc; };
+  CalendarStore           = { inherit Foundation; };
+  CloudKit                = { inherit Contacts CoreLocation Foundation; };
   Cocoa                   = { inherit AppKit CoreData; };
-  Collaboration           = {};
-  Contacts                = {};
+  Collaboration           = { inherit AppKit Foundation; };
+  Contacts                = { inherit Foundation; };
   ContactsUI              = { inherit AppKit; };
-  # Impure version of CoreFoundation, this should not be used unless another
-  # framework includes headers that are not available in the pure version.
-  CoreFoundation          = {};
   CoreAudio               = { inherit IOKit; };
-  CoreAudioKit            = { inherit AudioUnit; };
+  CoreAudioKit            = { inherit AudioUnit Cocoa; };
   CoreData                = {};
+  # Impure version of CoreFoundation, this should not be used unless another
+  # framework includes headers that are not available in the pure version.
+  CoreFoundation          = { inherit libobjc; };
   CoreGraphics            = { inherit Accelerate IOKit IOSurface SystemConfiguration; };
-  CoreImage               = {};
-  CoreLocation            = {};
-  CoreMIDI                = {};
+  CoreImage               = { inherit CoreVideo Foundation; };
+  CoreLocation            = { inherit Foundation; };
+  CoreMIDI                = { inherit libobjc; };
   CoreMIDIServer          = { inherit CoreMIDI; };
   CoreMedia               = { inherit ApplicationServices AudioToolbox AudioUnit CoreAudio CoreGraphics CoreVideo; };
   CoreMediaIO             = { inherit CoreMedia; };
   CoreText                = { inherit CoreGraphics; };
-  CoreVideo               = { inherit ApplicationServices CoreGraphics IOSurface OpenGL; };
+  CoreVideo               = { inherit ApplicationServices CoreGraphics IOSurface Metal OpenGL; };
   CoreWLAN                = { inherit SecurityFoundation; };
   CryptoTokenKit          = { inherit Foundation Security; };
-  DVDPlayback             = {};
-  DirectoryService        = {};
-  DiscRecording           = { inherit libobjc CoreServices IOKit; };
-  DiscRecordingUI         = {};
+  DVDPlayback             = { inherit ApplicationServices; };
+  DirectoryService        = { inherit libobjc; };
+  DiscRecording           = { inherit CoreServices Foundation IOKit libobjc; };
+  DiscRecordingUI         = { inherit Carbon Cocoa DiscRecording; };
   DiskArbitration         = { inherit IOKit; };
-  EventKit                = {};
-  ExceptionHandling       = {};
-  FWAUserLib              = {};
-  FinderSync              = {};
+  EventKit                = { inherit AddressBook AppKit CoreLocation Foundation; };
+  ExceptionHandling       = { inherit Foundation; };
+  FWAUserLib              = { inherit Foundation; };
+  FinderSync              = { inherit AppKit Foundation; };
   ForceFeedback           = { inherit IOKit; };
-  Foundation              = { inherit libobjc CoreFoundation Security ApplicationServices SystemConfiguration; };
-  GLKit                   = {};
+  GLKit                   = { inherit AppKit Foundation ModelIO OpenGL; };
   GLUT                    = { inherit OpenGL; };
-  GSS                     = {};
+  GSS                     = { inherit libobjc; };
   GameCenter              = {};
-  GameController          = {};
+  GameController          = { inherit AppKit Foundation; };
   GameKit                 = { inherit Cocoa Foundation GameCenter GameController GameplayKit Metal MetalKit ModelIO SceneKit SpriteKit; };
-  GameplayKit             = {};
+  GameplayKit             = { inherit Foundation SpriteKit simd; };
   Hypervisor              = {};
-  ICADevices              = { inherit libobjc Carbon IOBluetooth; };
-  IMServicePlugIn         = {};
-  Intents                 = {};
-  IOBluetoothUI           = { inherit IOBluetooth; };
-  IOKit                   = {};
+  ICADevices              = { inherit Carbon IOBluetooth libobjc; };
+  IMServicePlugIn         = { inherit Foundation; };
+  IOBluetoothUI           = { inherit Cocoa Foundation IOBluetooth; };
+  IOKit                   = { inherit libobjc; };
   IOSurface               = { inherit IOKit xpc; };
-  ImageCaptureCore        = {};
+  ImageCaptureCore        = { inherit Foundation; };
   ImageIO                 = { inherit CoreGraphics; };
-  InputMethodKit          = { inherit Carbon; };
-  InstallerPlugins        = {};
-  InstantMessage          = {};
-  JavaFrameEmbedding      = {};
-  JavaNativeFoundation    = {};
-  JavaRuntimeSupport      = {};
-  JavaScriptCore          = { inherit libobjc; };
+  InputMethodKit          = { inherit Carbon Cocoa; };
+  InstallerPlugins        = { inherit Cocoa Foundation; };
+  InstantMessage          = { inherit CoreVideo Foundation; };
+  Intents                 = { inherit CoreLocation Foundation; };
+  JavaFrameEmbedding      = { inherit Cocoa Foundation JavaVM; };
+  JavaNativeFoundation    = { inherit Foundation JavaVM; };
+  JavaRuntimeSupport      = { inherit Cocoa Foundation JavaVM; };
+  JavaScriptCore          = { inherit Foundation libobjc; };
   Kerberos                = {};
   Kernel                  = { inherit IOKit; };
   LDAP                    = {};
   LatentSemanticMapping   = { inherit Carbon; };
-  LocalAuthentication     = {};
-  MapKit                  = {};
+  LocalAuthentication     = { inherit Foundation; };
+  MapKit                  = { inherit AppKit CoreLocation Foundation; };
   MediaAccessibility      = { inherit CoreGraphics CoreText QuartzCore; };
-  MediaPlayer             = {};
-  MediaLibrary            = {};
+  MediaLibrary            = { inherit Foundation; };
+  MediaPlayer             = { inherit AVFoundation Foundation; };
   MediaToolbox            = { inherit AudioToolbox AudioUnit CoreMedia; };
-  Metal                   = {};
-  MetalKit                = { inherit ModelIO Metal; };
+  Metal                   = { inherit Foundation; };
+  MetalKit                = { inherit AppKit Metal ModelIO simd; };
+  ModelIO                 = { inherit Foundation simd; };
   MultipeerConnectivity   = { inherit Cocoa Foundation; };
-  ModelIO                 = {};
+  NetFS                   = { inherit libobjc; };
   NetworkExtension        = { inherit Foundation Network Security; };
-  NetFS                   = {};
-  NotificationCenter      = {};
-  OSAKit                  = { inherit Carbon; };
+  NotificationCenter      = { inherit AppKit; };
+  OSAKit                  = { inherit Carbon Cocoa; };
   OpenAL                  = {};
   OpenCL                  = { inherit IOSurface OpenGL; };
   OpenGL                  = {};
   PCSC                    = { inherit CoreData; };
   Photos                  = { inherit AVFoundation CoreGraphics CoreImage CoreLocation CoreMedia Foundation ImageIO; };
   PhotosUI                = { inherit AppKit Foundation MapKit Photos; };
-  PreferencePanes         = {};
-  PubSub                  = {};
-  QTKit                   = { inherit CoreMediaIO CoreMedia MediaToolbox QuickTime VideoToolbox; };
+  PreferencePanes         = { inherit Cocoa; };
+  PubSub                  = { inherit Foundation; };
+  QTKit                   = { inherit CoreMedia CoreMediaIO MediaToolbox QuickTime VideoToolbox; };
   QuickLook               = { inherit ApplicationServices; };
-  SafariServices          = { };
-  SceneKit                = { inherit GLKit; };
-  ScreenSaver             = {};
-  Scripting               = {};
-  ScriptingBridge         = {};
+  SafariServices          = { inherit AppKit Foundation; };
+  SceneKit                = { inherit GLKit QuartzCore; };
+  ScreenSaver             = { inherit AppKit Foundation; };
+  Scripting               = { inherit Foundation; };
+  ScriptingBridge         = { inherit Foundation; };
   Security                = { inherit IOKit; };
   SecurityFoundation      = {};
-  SecurityInterface       = { inherit Security SecurityFoundation; };
-  ServiceManagement       = { inherit Security; };
-  Social                  = {};
-  SpriteKit               = {};
-  StoreKit                = {};
-  SyncServices            = {};
+  SecurityInterface       = { inherit AppKit Cocoa Security SecurityFoundation; };
+  ServiceManagement       = { inherit Security xpc; };
+  Social                  = { inherit AppKit; };
+  SpriteKit               = { inherit AppKit Cocoa CoreGraphics Foundation simd; };
+  StoreKit                = { inherit Foundation; };
+  SyncServices            = { inherit Foundation; };
   SystemConfiguration     = { inherit Security; };
   TWAIN                   = { inherit Carbon; };
   Tcl                     = {};
   VideoDecodeAcceleration = { inherit CoreVideo; };
   VideoToolbox            = { inherit CoreMedia CoreVideo; };
-  WebKit                  = { inherit libobjc ApplicationServices Carbon JavaScriptCore OpenGL; };
+  WebKit                  = { inherit AppKit ApplicationServices Carbon JavaScriptCore OpenGL libobjc; };
 
   # Umbrellas
   Accelerate          = { inherit CoreWLAN IOBluetooth; };
   ApplicationServices = { inherit CoreGraphics CoreServices CoreText ImageIO; };
-  Carbon              = { inherit libobjc ApplicationServices CoreServices Foundation IOKit Security QuartzCore; };
+  Carbon              = { inherit ApplicationServices CoreServices Foundation IOKit QuartzCore Security libobjc; };
   CoreBluetooth       = {};
   # TODO: figure out which part of the umbrella depends on CoreFoundation and move it there.
-  CoreServices        = { inherit CFNetwork CoreFoundation CoreAudio CoreData DiskArbitration Security NetFS OpenDirectory ServiceManagement; };
+  CoreServices        = { inherit CFNetwork CoreAudio CoreData CoreFoundation DiskArbitration NetFS OpenDirectory Security ServiceManagement; };
+  Foundation          = { inherit ApplicationServices CoreFoundation CoreGraphics Security libobjc; };
   IOBluetooth         = { inherit CoreBluetooth IOKit; };
-  JavaVM              = {};
+  JavaVM              = { inherit AppKit Foundation; };
   OpenDirectory       = {};
-  Quartz              = { inherit QuartzCore QuickLook QTKit; };
-  QuartzCore          = { inherit libobjc ApplicationServices CoreVideo OpenCL CoreImage Metal; };
+  Quartz              = { inherit AppKit Cocoa ImageCaptureCore QTKit QuartzCore QuickLook; };
+  QuartzCore          = { inherit ApplicationServices CoreImage CoreVideo Metal OpenCL libobjc; };
   QuickTime           = { inherit ApplicationServices AudioUnit Carbon CoreAudio CoreServices OpenGL QuartzCore; };
 
-  vmnet = {};
+  vmnet = { inherit libobjc xpc; };
 }
