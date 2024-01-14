From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Sun, 14 Jan 2024 23:07:27 +0000
Message-ID: <256956.c1891104066@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-1891104066
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only error I hit now when building the Swift 5.9.2 derivation on `x86_64-darwin` is
```
[1275/1387] Compiling /tmp/nix-build-swift-5.9.2.drv-0/build/swift/stdlib/public/libexec/swift-backtrace//OSX/x86_64/swift_backtrace_macosx_x86_64.o
FAILED: stdlib/public/libexec/swift-backtrace/OSX/x86_64/swift_backtrace_macosx_x86_64.o /tmp/nix-build-swift-5.9.2.drv-0/build/swift/stdlib/public/libexec/swift-backtrace/OSX/x86_64/swift_>
cd /tmp/nix-build-swift-5.9.2.drv-0/build/swift/stdlib/public/libexec/swift-backtrace && /nix/store/101zq7jbr3w3q0v2f1xyz9y6d488f4lv-cmake-3.27.8/bin/cmake -E make_directory /tmp/nix-build->
<unknown>:0: warning: -link-objc-runtime is no longer supported on Apple platforms
<unknown>:0: warning: overriding '-mmacos-version-min=10.15' option with '-target x86_64-apple-macosx10.13'
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/libexec/swift-backtrace/main.swift:141:19: error: cannot find 'CLOCK_MONOTONIC' in scope
    clock_gettime(CLOCK_MONOTONIC, &startTime)
                  ^~~~~~~~~~~~~~~
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/libexec/swift-backtrace/main.swift:143:19: error: cannot find 'CLOCK_MONOTONIC' in scope
    clock_gettime(CLOCK_MONOTONIC, &endTime)
                  ^~~~~~~~~~~~~~~
```
