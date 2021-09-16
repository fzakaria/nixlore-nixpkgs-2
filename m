From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Thu, 16 Sep 2021 16:29:27 +0000
Message-ID: <137512.c921052427@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-921052427
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/tmp/kitty tags/v0.23.1* 17s
❯ git describe
v0.23.1

/tmp/kitty tags/v0.23.1*
❯ git diff    
diff --git a/setup.py b/setup.py
index a9138efe..39ff9f7f 100755
--- a/setup.py
+++ b/setup.py
@@ -231,7 +231,7 @@ def test_compile(cc: str, *cflags: str, src: Optional[str] = None, lang: str = '
     src = src or 'int main(void) { return 0; }'
     p = subprocess.Popen(
         [cc] + list(cflags) + ['-x', lang, '-o', os.devnull, '-'],
-        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, stdin=subprocess.PIPE,
+        stdin=subprocess.PIPE,
     )
     stdin = p.stdin
     assert stdin is not None
@@ -240,7 +240,9 @@ def test_compile(cc: str, *cflags: str, src: Optional[str] = None, lang: str = '
         stdin.close()
     except BrokenPipeError:
         return False
-    return p.wait() == 0
+    exit_code = p.wait()
+    print('exit_code:', exit_code)
+    return exit_code == 0
 
 
 def first_successful_compile(cc: str, *cflags: str, src: Optional[str] = None, lang: str = 'c') -> str:
diff --git a/shell.nix b/shell.nix
index 0f1265c3..6c73fb91 100644
--- a/shell.nix
+++ b/shell.nix
@@ -4,7 +4,7 @@ with pkgs;
 let
   inherit (lib) optional optionals;
   inherit (xorg) libX11 libXrandr libXinerama libXcursor libXi libXext;
-  inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
+  inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL UserNotifications;
   harfbuzzWithCoreText = harfbuzz.override { withCoreText = stdenv.isDarwin; };
 in
 mkShell rec {
@@ -19,6 +19,7 @@ mkShell rec {
     IOKit
     Kernel
     OpenGL
+    UserNotifications
     libpng
     python3
     zlib

/tmp/kitty tags/v0.23.1*
❯ nix-shell --pure 

[nix-shell:/private/tmp/kitty]$ make debug
python3 setup.py build  --debug
CC: clang (11, 1)
mktemp: failed to create file via template ‘/dev/null.XXXXXX’: Permission denied
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
exit_code: 1
mktemp: failed to create file via template ‘/dev/null.XXXXXX’: Permission denied
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
exit_code: 1
mktemp: failed to create file via template ‘/dev/null.XXXXXX’: Permission denied
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
exit_code: 1
[2/2] Building launcher... done
Compiling kitty/cocoa_window.m ...
clang -MMD -DDEBUG -DPRIMARY_VERSION=4000 -DSECONDARY_VERSION=23 -DXT_VERSION="0.23.1" -DKITTY_USE_DEPRECATED_MACOS_NOTIFICATION_API -DGL_SILENCE_DEPRECATION -Wextra -Wfloat-conversion -Wno-missing-field-initializers -Wall -Wstrict-prototypes -std=c11 -pedantic-errors -Werror -g3 -Og -fwrapv -pipe -fvisibility=hidden -D_FORTIFY_SOURCE=2 -DKITTY_DEBUG_BUILD -pthread -I/nix/store/sq38a6xlqk29fwyflx1pws9c96yq4vya-zlib-1.2.11-dev/include -I/nix/store/nl6bnw3cq8l3805mkkr39dzqr58p060z-libpng-apng-1.6.37-dev/include/libpng16 -I/nix/store/pzz09s2cszwnkxls3hv0q8gigmc12cgc-lcms2-2.12-dev/include -I/nix/store/nq04xhrlrss45ddh08hsfcmyw0rymab2-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/include/python3.9 -c kitty/cocoa_window.m -o build/fast_data_types-cocoa_window.m.o
kitty/cocoa_window.m:178:37: error: 'NSUserNotificationCenter' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
    - (void)userNotificationCenter:(NSUserNotificationCenter *)center
                                    ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:118:12: note: 'NSUserNotificationCenter' has been explicitly marked deprecated here
@interface NSUserNotificationCenter : NSObject {
           ^
kitty/cocoa_window.m:179:37: error: 'NSUserNotification' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
            didDeliverNotification:(NSUserNotification *)notification {
                                    ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:24:12: note: 'NSUserNotification' has been explicitly marked deprecated here
@interface NSUserNotification : NSObject <NSCopying> {
           ^
kitty/cocoa_window.m:183:38: error: 'NSUserNotificationCenter' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
    - (BOOL) userNotificationCenter:(NSUserNotificationCenter *)center
                                     ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:118:12: note: 'NSUserNotificationCenter' has been explicitly marked deprecated here
@interface NSUserNotificationCenter : NSObject {
           ^
kitty/cocoa_window.m:184:40: error: 'NSUserNotification' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
            shouldPresentNotification:(NSUserNotification *)notification {
                                       ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:24:12: note: 'NSUserNotification' has been explicitly marked deprecated here
@interface NSUserNotification : NSObject <NSCopying> {
           ^
kitty/cocoa_window.m:189:38: error: 'NSUserNotificationCenter' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
    - (void) userNotificationCenter:(NSUserNotificationCenter *)center
                                     ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:118:12: note: 'NSUserNotificationCenter' has been explicitly marked deprecated here
@interface NSUserNotificationCenter : NSObject {
           ^
kitty/cocoa_window.m:190:38: error: 'NSUserNotification' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
            didActivateNotification:(NSUserNotification *)notification {
                                     ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:24:12: note: 'NSUserNotification' has been explicitly marked deprecated here
@interface NSUserNotification : NSObject <NSCopying> {
           ^
kitty/cocoa_window.m:205:5: error: 'NSUserNotificationCenter' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
    NSUserNotificationCenter *center = [NSUserNotificationCenter defaultUserNotificationCenter];
    ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:118:12: note: 'NSUserNotificationCenter' has been explicitly marked deprecated here
@interface NSUserNotificationCenter : NSObject {
           ^
kitty/cocoa_window.m:205:66: error: 'NSUserNotificationCenter' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
    NSUserNotificationCenter *center = [NSUserNotificationCenter defaultUserNotificationCenter];
                                                                 ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:118:12: note: 'NSUserNotificationCenter' has been explicitly marked deprecated here
@interface NSUserNotificationCenter : NSObject {
           ^
kitty/cocoa_window.m:208:5: error: 'NSUserNotification' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
    NSUserNotification *n = [NSUserNotification new];
    ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:24:12: note: 'NSUserNotification' has been explicitly marked deprecated here
@interface NSUserNotification : NSObject <NSCopying> {
           ^
kitty/cocoa_window.m:208:49: error: 'NSUserNotification' is deprecated: first deprecated in macOS 11.0 - All NSUserNotifications API should be replaced with UserNotifications.frameworks API [-Werror,-Wdeprecated-declarations]
    NSUserNotification *n = [NSUserNotification new];
                                                ^
/nix/store/ans3v1vy096aa7qycpqazyqgw3d0yypz-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h:24:12: note: 'NSUserNotification' has been explicitly marked deprecated here
@interface NSUserNotification : NSObject <NSCopying> {
           ^
10 errors generated.
make: *** [Makefile:19: debug] Error 1

[nix-shell:/private/tmp/kitty]$                                                                                                                                [nix-shell:/private/tmp/kitty]$ 
```
Notice the clang version: `CC: clang (11, 1)`
