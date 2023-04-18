From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: init at 3.11
Date: Tue, 18 Apr 2023 15:14:28 +0000
Message-ID: <224564.rc1170191703@nixpkgs.nixlore.dev>
In-Reply-To: <224564.patch.28288bfb69cb@nixpkgs.nixlore.dev>
References: <224564@nixpkgs.nixlore.dev> <224564.patch.28288bfb69cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224564#discussion_r1170191703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Emulator of x86-based machines based on PCem.";
> +    homepage = "https://86box.net/";
> +    license = with licenses; [ gpl2Only ] ++ optional unfreeEnableDiscord unfree;
> +    maintainers = [ maintainers.jchw ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.linux;
```
```
In file included from /tmp/nix-build-86Box-3.11.drv-0/source/src/qt/qt_rendererstack.cpp:46:
In file included from /nix/store/60nsyskk4gpgx3galrywx36d6p21206m-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.h:11:
In file included from /nix/store/60nsyskk4gpgx3galrywx36d6p21206m-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h:9:
In file included from /nix/store/60nsyskk4gpgx3galrywx36d6p21206m-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h:16:
In file included from /nix/store/60nsyskk4gpgx3galrywx36d6p21206m-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h:15:
In file included from /nix/store/60nsyskk4gpgx3galrywx36d6p21206m-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h:15:
In file included from /nix/store/60nsyskk4gpgx3galrywx36d6p21206m-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGDataProvider.h:15:
/nix/store/d6x5syfnqgkz0lxq9qpadfjmvb7axc34-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
                                                                                  ^
/nix/store/d6x5syfnqgkz0lxq9qpadfjmvb7axc34-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error: expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ), // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted
                                                                                                 ^
/nix/store/d6x5syfnqgkz0lxq9qpadfjmvb7axc34-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error: expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 10.7.3 and later, use the secure information included at creation time to provide the ability to access the resource in a sandboxed process.
                                                                                    ^
3 errors generated.
make[2]: *** [src/qt/CMakeFiles/ui.dir/build.make:334: src/qt/CMakeFiles/ui.dir/qt_rendererstack.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1248: src/qt/CMakeFiles/ui.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
error: builder for '/nix/store/an7rkica0g1h756h7pwvxdxwiaf8z4bp-86Box-3.11.drv' failed with exit code 2;
```
