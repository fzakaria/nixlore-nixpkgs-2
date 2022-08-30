From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freedv does not build on darwin
Date: Tue, 30 Aug 2022 09:24:08 +0000
Message-ID: <165422.c1231403131@nixpkgs.nixlore.dev>
In-Reply-To: <165422@nixpkgs.nixlore.dev>
References: <165422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165422#issuecomment-1231403131
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing the issue, even after #188912:

```
[ 98%] Building CXX object src/CMakeFiles/freedv.dir/osx_interface.mm.o
/tmp/nix-build-freedv-1.8.3.1.drv-0/source/src/osx_interface.mm:39:34: error: 'authorizationStatusForMediaType:' is unavailable: not available on macOS
        switch ([AVCaptureDevice authorizationStatusForMediaType:AVMediaTypeAudio])
                                 ^
/nix/store/7p9934237p23q5arpj4y0azrz36zdnc1-apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h:1617:1: note: 'authorizationStatusForMediaType:' has been explicitly marked unavailable here
+ (AVAuthorizationStatus)authorizationStatusForMediaType:(NSString *)mediaType NS_AVAILABLE_IOS(7_0);
^
/tmp/nix-build-freedv-1.8.3.1.drv-0/source/src/osx_interface.mm:41:18: error: 'AVAuthorizationStatusAuthorized' is unavailable: not available on macOS
            case AVAuthorizationStatusAuthorized:
                 ^
/nix/store/7p9934237p23q5arpj4y0azrz36zdnc1-apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h:1591:28: note: 'AVAuthorizationStatus' has been explicitly marked unavailable here
typedef NS_ENUM(NSInteger, AVAuthorizationStatus) {
                           ^
/tmp/nix-build-freedv-1.8.3.1.drv-0/source/src/osx_interface.mm:46:18: error: 'AVAuthorizationStatusNotDetermined' is unavailable: not available on macOS
            case AVAuthorizationStatusNotDetermined:
                 ^
/nix/store/7p9934237p23q5arpj4y0azrz36zdnc1-apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h:1591:28: note: 'AVAuthorizationStatus' has been explicitly marked unavailable here
typedef NS_ENUM(NSInteger, AVAuthorizationStatus) {
                           ^
/tmp/nix-build-freedv-1.8.3.1.drv-0/source/src/osx_interface.mm:51:34: error: 'requestAccessForMediaType:completionHandler:' is unavailable: not available on macOS
                [AVCaptureDevice requestAccessForMediaType:AVMediaTypeAudio completionHandler:^(BOOL granted) {
                                 ^
/nix/store/7p9934237p23q5arpj4y0azrz36zdnc1-apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h:1645:1: note: 'requestAccessForMediaType:completionHandler:' has been explicitly marked unavailable here
+ (void)requestAccessForMediaType:(NSString *)mediaType completionHandler:(void (^)(BOOL granted))handler NS_AVAILABLE_IOS(7_0);
^
/tmp/nix-build-freedv-1.8.3.1.drv-0/source/src/osx_interface.mm:64:18: error: 'AVAuthorizationStatusDenied' is unavailable: not available on macOS
            case AVAuthorizationStatusDenied:
                 ^
/nix/store/7p9934237p23q5arpj4y0azrz36zdnc1-apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h:1591:28: note: 'AVAuthorizationStatus' has been explicitly marked unavailable here
typedef NS_ENUM(NSInteger, AVAuthorizationStatus) {
                           ^
/tmp/nix-build-freedv-1.8.3.1.drv-0/source/src/osx_interface.mm:65:18: error: 'AVAuthorizationStatusRestricted' is unavailable: not available on macOS
            case AVAuthorizationStatusRestricted:
                 ^
/nix/store/7p9934237p23q5arpj4y0azrz36zdnc1-apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h:1591:28: note: 'AVAuthorizationStatus' has been explicitly marked unavailable here
typedef NS_ENUM(NSInteger, AVAuthorizationStatus) {
                           ^
6 errors generated.
make[2]: *** [src/CMakeFiles/freedv.dir/build.make:384: src/CMakeFiles/freedv.dir/osx_interface.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:198: src/CMakeFiles/freedv.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/lqk8awqfnzbwsblsljscy0wdgsd7mi68-freedv-1.8.3.1.drv' failed with exit code 2
```

This is on:

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(nknezevi1): `""`
 - nixpkgs: `/nix/store/v68778p04m060nncykf47xls201y561v-nixpkgs-src`
