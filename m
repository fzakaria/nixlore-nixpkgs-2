From: "Ivan Babrou" <github@ivan.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/71] darwin.apple_sdk.frameworks: add missing dependencies
Date: Thu, 26 Nov 2020 11:43:41 +0000
Message-ID: <105026.patch.68733c16f52c@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026/commits/68733c16f52cfc30ee1550fa362f5fb126f0e0a7
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/5mgn511gbldf7xl5kjm27z9lj10xcycl-apple-framework-CoreData-11.0.0/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h:10:9: fatal error: 'CloudKit/CKDatabase.h' file not found
        ^~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```

```
/nix/store/a7k7kqj08602785vsrss0xa85b08hik4-apple-framework-CloudKit-11.0.0/Library/Frameworks/CloudKit.framework/Headers/CKRecord.h:9:9: fatal error: 'CoreLocation/CLLocation.h' file not found
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
---
 pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
index 0a605c198a19..c8f8ccc4a081 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
@@ -26,18 +26,18 @@
   CallKit                          = {};
   Carbon                           = { inherit ApplicationServices CoreServices Foundation IOKit QuartzCore Security libobjc; };
   ClassKit                         = {};
-  CloudKit                         = {};
+  CloudKit                         = { inherit CoreLocation; };
   Cocoa                            = { inherit AppKit CoreData; };
   Collaboration                    = {};
   ColorSync                        = {};
   Combine                          = {};
   Contacts                         = {};
   ContactsUI                       = {};
-  CoreAudio                        = { inherit IOKit; };
+  CoreAudio                        = { inherit IOKit CoreAudioTypes; };
   CoreAudioKit                     = { inherit AudioUnit; };
   CoreAudioTypes                   = {};
   CoreBluetooth                    = {};
-  CoreData                         = {};
+  CoreData                         = { inherit CloudKit; };
   CoreDisplay                      = {};
   CoreFoundation                   = { inherit libobjc; };
   CoreGraphics                     = { inherit Accelerate IOKit IOSurface SystemConfiguration; };
