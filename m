From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Tue, 16 Jan 2024 21:24:09 +0000
Message-ID: <190129.c1894535242@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1894535242
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the off chance that anyone knows anything about darwin/swift.  This reproduces the problem, but only on x86_64, not aarch64:
```
$ nix-shell --expr 'with import ./. { system = "x86_64-darwin"; }; stdenv.mkDerivation { name = "test"; buildInputs = [ swift ]; }' --run 'echo "import Darwin" | swiftc - -o /dev/null'
<stdin>:1:8: error: cannot load underlying module for 'Darwin'
import Darwin
       ^
<unknown>:0: note: did you forget to set an SDK using -sdk or SDKROOT?
<unknown>:0: note: use "xcrun swiftc" to select the default macOS SDK installed with Xcode
```
@stephank Sorry for the ping, but perhaps you can help with this.

The following works:
```
$ nix-shell --expr 'with import ./. { system = "aarch64-darwin"; }; stdenv.mkDerivation { name = "test"; buildInputs = [ swift ]; }' --run 'echo "import Darwin" | swiftc - -o /dev/null'
```
 I've been trying to bisect this.  So far, I know the behaviour is the same at 7220d26ed5d20cfbcbee81644fcdfc91932fcbb0, but it's going slow from there due to rebuilds.  None of the earlier points I've tried have a working swift package.

...

I made some progress.  I didn't realise I needed to change the `stdenv`.  So now I have:

`nix-shell --expr 'with import ./. { system = "x86_64-darwin"; }; darwin.apple_sdk_11_0.stdenv.mkDerivation { name = "test"; buildInputs = [ swift darwin.apple_sdk_11_0.frameworks.Foundation ]; }' --pure --run 'echo "import Foundation" | swiftc -c - -o /dev/null'`

and the result is:
```
/nix/store/60wcgngq9zc2ij96zxa4vjaysipw18hr-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:9: note: while building module 'CoreServices' imported from /nix/store/60wcgngq9zc2ij96zxa4vjaysipw18hr-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
#import <CoreServices/CoreServices.h>
        ^
/nix/store/l1a1fvvpbqwsdp2nzvslj55ybr5agbfx-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/MachineExceptions.h:22:10: note: while building module '_Builtin_intrinsics' imported from /nix/store/l1a1fvvpbqwsdp2nzvslj55ybr5agbfx-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/MachineExceptions.h:22:
#include <emmintrin.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "immintrin.h"
        ^
/nix/store/l2vnd8n6xmyp0zmdx3b123qyrz6iklw4-clang-wrapper-16.0.6/resource-root/include/immintrin.h:31:10: note: in file included from /nix/store/l2vnd8n6xmyp0zmdx3b123qyrz6iklw4-clang-wrapper-16.0.6/resource-root/include/immintrin.h:31:
#include <emmintrin.h>
         ^
/nix/store/l2vnd8n6xmyp0zmdx3b123qyrz6iklw4-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:43:9: error: _Float16 is not supported on this target
[...]
```
But again it works on aarch64.

...

This one was due to a clang 15/16 mismatch.  Using either `apple_sdk_11_0.llvmPackages_15.stdenv` or `swiftPackages.stdenv` fixed it.
