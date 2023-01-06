From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bupstash, httm, rustpython: unbreak on x86_64-darwin
Date: Fri, 06 Jan 2023 21:45:46 +0000
Message-ID: <209065.c1374170824@nixpkgs.nixlore.dev>
In-Reply-To: <209065@nixpkgs.nixlore.dev>
References: <209065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209065#issuecomment-1374170824
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build of `rustpython` fails for me on macos 10.15 with:

```
... "/private/tmp/nix-build-rustpython-unstable-2022-10-11.drv-0/rustcLFkw5h/liblibz_sys-20dafea5d1a0a1f5.rlib" "/nix/store/jm0hjqf69frydhbsicw2is6bkkqqvqqb-rustc-1.65.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-3097cb3d32beb6d3.rlib" "-lc" "-framework" "SystemConfiguration" "-framework" "CoreFoundation" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/nix/store/jm0hjqf69frydhbsicw2is6bkkqqvqqb-rustc-1.65.0/lib/rustlib/x86_64-apple-darwin/lib" "-o" "/private/tmp/nix-build-rustpython-unstable-2022-10-11.drv-0/source/target/x86_64-apple-darwin/release/deps/rustpython-b0f2d5c278c4a86b" "-Wl,-dead_strip" "-nodefaultlibs"
    = note: /nix/store/3mdvw7gabrzixwa5capbvxbngz4dv70r-clang-wrapper-11.1.0/bin/ld: line 254: /nix/store/b89dcicsmqr71fm61nqzfg2afydr0w97-cctools-binutils-darwin-973.0.1/bin/ld: Argument list too long
```

following an extremely long ld command
