From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Mon, 13 Sep 2021 01:57:30 +0000
Message-ID: <137512.c917773996@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-917773996
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First patch:
```
$ make debug
python3 setup.py build  --debug
CC: clang (11, 1)
mktemp: failed to create file via template ‘/dev/null.XXXXXX’: Permission denied
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
mktemp: failed to create file via template ‘/dev/null.XXXXXX’: Permission denied
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
<stdin>:1:10: fatal error: 'UserNotifications/UserNotifications.h' file not found
#include <UserNotifications/UserNotifications.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[32/61] Compiling [cocoa] glfw/vulkan.c ... done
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
```
Second patch:
```
$ make debug
python3 setup.py build  --debug
CC: clang (11, 1)
<stdin>:1:10: fatal error: 'UserNotifications/UserNotifications.h' file not found
#include <UserNotifications/UserNotifications.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[32/61] Compiling [cocoa] glfw/vulkan.c ... done
Compiling kitty/cocoa_window.m ...
clang -MMD -DDEBUG -DPRIMARY_VERSION=4000 -DSECONDARY_VERSION=23 -DXT_VERSION="0.23.1" -DKITTY_USE_DEPRECATED_MACOS_NOTIFICATION_API -DGL_SILENCE_DEPRECATION -Wextra -Wfloat-conversion -Wno-missing-field-initializers -Wall -Wstrict-prototypes -std=c11 -pedantic-errors -Werror -g3 -Og -fwrapv -fstack-protector-strong -pipe -fvisibility=hidden -D_FORTIFY_SOURCE=2 -DKITTY_DEBUG_BUILD -pthread -I/nix/store/sq38a6xlqk29fwyflx1pws9c96yq4vya-zlib-1.2.11-dev/include -I/nix/store/nl6bnw3cq8l3805mkkr39dzqr58p060z-libpng-apng-1.6.37-dev/include/libpng16 -I/nix/store/pzz09s2cszwnkxls3hv0q8gigmc12cgc-lcms2-2.12-dev/include -I/nix/store/nq04xhrlrss45ddh08hsfcmyw0rymab2-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/include/python3.9 -c kitty/cocoa_window.m -o build/fast_data_types-cocoa_window.m.o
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
```
