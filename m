From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.19.0 -> 0.20.0
Date: Mon, 16 Jan 2023 18:15:17 +0000
Message-ID: <210498.c1384412085@nixpkgs.nixlore.dev>
In-Reply-To: <210498@nixpkgs.nixlore.dev>
References: <210498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210498#issuecomment-1384412085
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I see now that it doesn't ~~work~~ build on aarch64-darwin and x86_64-darwin anymore while [it did last time](https://github.com/NixOS/nixpkgs/pull/202988/checks?check_run_id=9718586056):
```
       >    Compiling gitoxide v0.20.0 (/private/tmp/nix-build-gitoxide-0.20.0.drv-0/source)
       > error: linking with `/nix/store/da41skz6xclm0v9gl88q34jkhfp0zx6b-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
       >   |
       >   = note: "/nix/store/da41skz6xclm0v9gl88q34jkhfp0zx6b-clang-wrapper-11.1.0/bin/cc" "-arch" "x86_64" "-m64" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/rustceQWAuX/symbols.o" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/source/target/x86_64-apple-darwin/release/deps/gix-d464f8444b3a7396.gix.2fc604d1-cgu.0.rcgu.o" "-L" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/source/target/x86_64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/source/target/release/deps" "-L" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/source/target/x86_64-apple-darwin/release/build/libz-sys-3455178bb9658416/out/lib" "-L" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/source/target/x86_64-apple-darwin/release/build/sha1-asm-b9f0f1be1b46fc8a/out" "-L" "/nix/store/jm0hjqf69frydhbsicw2is6bkkqqvqqb-rustc-1.65.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/rustceQWAuX/liblibz_sys-9b7ab3ba36b04ec4.rlib" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/rustceQWAuX/libsha1_asm-b9bbaa226c131451.rlib" "/nix/store/jm0hjqf69frydhbsicw2is6bkkqqvqqb-rustc-1.65.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-3097cb3d32beb6d3.rlib" "-lcurl" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/nix/store/jm0hjqf69frydhbsicw2is6bkkqqvqqb-rustc-1.65.0/lib/rustlib/x86_64-apple-darwin/lib" "-o" "/private/tmp/nix-build-gitoxide-0.20.0.drv-0/source/target/x86_64-apple-darwin/release/deps/gix-d464f8444b3a7396" "-Wl,-dead_strip" "-nodefaultlibs"
       >   = note: ld: library not found for -lcurl
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       >           
       >
       > error: could not compile `gitoxide` due to previous error
       For full logs, run 'nix log /nix/store/5s11jnl88f15kmmw8xbby3fvkyblqydy-gitoxide-0.20.0.drv'.
```

I don't have a MacOS machine to debug this unfortunately and can only confirm that it does build and work correctly on my NixOS installation.
There is an [alternative `reqwest` backend](https://github.com/Byron/gitoxide/discussions/666) that doesn't use `curl` but upstream has not switched to it because it is feature incomplete.

*Maybe* relevant: https://github.com/Byron/gitoxide/issues/602
