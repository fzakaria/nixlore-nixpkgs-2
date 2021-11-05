From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Fri, 05 Nov 2021 13:35:26 +0000
Message-ID: <137512.c961899737@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-961899737
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/src/nixpkgs kitty* ⇣⇡ 9s
❯ git diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3db28ab3926..4de79aaf2c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1049,9 +1049,8 @@ with pkgs;
   kitty = callPackage ../applications/terminal-emulators/kitty {
     harfbuzz = harfbuzz.override { withCoreText = stdenv.isDarwin; };
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
-    UserNotifications = if (builtins.hasAttr "UserNotifications" darwin.apple_sdk.frameworks)
-      then darwin.apple_sdk.frameworks.UserNotifications
-      else null;
+  } // lib.optionalAttrs (builtins.hasAttr "UserNotifications" darwin.apple_sdk.frameworks) {
+    inherit (darwin.apple_sdk.frameworks) UserNotifications;
   };
 
   lifecycled = callPackage ../tools/misc/lifecycled { };

~/src/nixpkgs kitty* ⇣⇡
❯ nix build .#kitty 
warning: Git tree '/Users/azuwis/src/nixpkgs' is dirty
error: builder for '/nix/store/f2jpjg5jyx4rzf907jmxan17klsq6lrr-kitty-0.23.1.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/c1lc32m1pvspxvx3akkkl3n8ag4f8j5x-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:24:12: note: 'NSUserNotification' has been explicitly marked deprecated here
       > @interface NSUserNotification : NSObject <NSCopying> {
       >            ^
       > kitty/cocoa_window.m:208:49: error: 'NSUserNotification' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
       >     NSUserNotification *n = [NSUserNotification new];
       >                                                 ^
       > /nix/store/c1lc32m1pvspxvx3akkkl3n8ag4f8j5x-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:24:12: note: 'NSUserNotification' has been explicitly marked deprecated here
       > @interface NSUserNotification : NSObject <NSCopying> {
       >            ^
       > 10 errors generated.
       For full logs, run 'nix log /nix/store/f2jpjg5jyx4rzf907jmxan17klsq6lrr-kitty-0.23.1.drv'.
```
