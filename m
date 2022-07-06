From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Wed, 06 Jul 2022 02:19:52 +0000
Message-ID: <176661.c1175703967@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1175703967
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @toonn and I were discussing this on Matrix this morning. It should, but buildGo118Module/Package will need some small changes to use the newer SDK.
>
> I was able to use [this patch](https://gist.github.com/reckenrode/6ece414820e3d70af07ee14824b4cd03) on top of the 11.0 SDK branch to build talosctl on x86_64-darwin. I assume other Go packages should also build, but I didn’t test them.

I still got some other compile errors with this patch, any idea what's going wrong? Maybe some c compiler version need to be bumped?
```
# github.com/keybase/go-keychain
In file included from vendor/github.com/keybase/go-keychain/corefoundation_1.10.go:9:
In file included from /nix/store/y39fwlqp8qk6hqmxcc87wxfa8k1vap8m-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
In file included from /nix/store/y39fwlqp8qk6hqmxcc87wxfa8k1vap8m-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
In file included from /nix/store/y39fwlqp8qk6hqmxcc87wxfa8k1vap8m-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
/nix/store/y39fwlqp8qk6hqmxcc87wxfa8k1vap8m-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same s
andboxed process to access the resource after being relaunched
                                                                                  ^
/nix/store/y39fwlqp8qk6hqmxcc87wxfa8k1vap8m-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error: expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ), // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecuritySco
pe, at resolution time only read access to the resource will be granted
                                                                                                 ^
/nix/store/y39fwlqp8qk6hqmxcc87wxfa8k1vap8m-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error: expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 10.7.3 and later, use the secure information included at creation time to provide
 the ability to access the resource in a sandboxed process.
                                                                                    ^
3 errors generated.
```
