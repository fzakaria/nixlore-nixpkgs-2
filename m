From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Fri, 01 Sep 2023 20:48:27 +0000
Message-ID: <252244.c1703304367@nixpkgs.nixlore.dev>
In-Reply-To: <252244@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1703304367
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for all the breakage, everyone.

Reproduced:
```
In file included from conftest.c:94:
In file included from /nix/store/iy96vknf1ys9wcc5pszp5w28q06xanmw-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/AppKit.h:10:
In file included from /nix/store/n24xqnvfvws10yrjk9zji321jn180rqj-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:6:
In file included from /nix/store/ffi4579amxkrril5vs39nhi8lggk18j2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
In file included from /nix/store/ffi4579amxkrril5vs39nhi8lggk18j2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
In file included from /nix/store/ffi4579amxkrril5vs39nhi8lggk18j2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
/nix/store/ffi4579amxkrril5vs39nhi8lggk18j2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
                                                                                  ^
/nix/store/ffi4579amxkrril5vs39nhi8lggk18j2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error: expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ), // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted
                                                                                                 ^
/nix/store/ffi4579amxkrril5vs39nhi8lggk18j2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error: expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 10.7.3 and later, use the secure information included at creation time to provide the ability to access the resource in a sandboxed process.
                                                                                    ^
In file included from conftest.c:94:
In file included from /nix/store/iy96vknf1ys9wcc5pszp5w28q06xanmw-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/AppKit.h:10:
In file included from /nix/store/n24xqnvfvws10yrjk9zji321jn180rqj-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:10:
In file included from /nix/store/n24xqnvfvws10yrjk9zji321jn180rqj-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:9:
In file included from /nix/store/n24xqnvfvws10yrjk9zji321jn180rqj-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSOrderedCollectionDifference.h:7:
/nix/store/n24xqnvfvws10yrjk9zji321jn180rqj-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSOrderedCollectionChange.h:51:11: error: expected ';' after method prototype
- (id)init API_UNAVAILABLE(macos, ios, watchos, tvos);
          ^
In file included from conftest.c:94:
In file included from /nix/store/iy96vknf1ys9wcc5pszp5w28q06xanmw-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/AppKit.h:10:
In file included from /nix/store/n24xqnvfvws10yrjk9zji321jn180rqj-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:12:
/nix/store/n24xqnvfvws10yrjk9zji321jn180rqj-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSBundle.h:156:21: error: expected ';' after method prototype
- (instancetype)init API_UNAVAILABLE(macos, ios, watchos, tvos);
                    ^
```
Initial diagnosis: seems to be SDK-related? But we migrated to only using `apple_sdk_11_0` and its associated `callPackage` ...

https://discourse.nixos.org/t/need-help-from-darwin-users-syntax-errors-in-library-frameworks-foundation-framework-headers/30467
