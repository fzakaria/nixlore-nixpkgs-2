From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift on nixos can't compile hello world: error: undefined reference to '__dso_handle'
Date: Sun, 24 Sep 2023 12:22:00 +0000
Message-ID: <242779.c1732558769@nixpkgs.nixlore.dev>
In-Reply-To: <242779@nixpkgs.nixlore.dev>
References: <242779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1732558769
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not responding here sooner.

Swift requires a Clang stdenv. That's the default on Darwin (hence why the command works), but not on Linux. I don't know how you'd select a different stdenv using `nix shell` or `nix-shell`.

Maybe we can guard against non-clang stdenv in our wrapper, but I haven't tried.

> It does, but I think you're right that something is polluting my env, regardless:

These `/usr/lib/` references are normal (and required) on macOS, they're part of ABI stability. They're like system frameworks in that regard. (Trying to link your own `libswiftCore` results in warnings about duplicate ObjC class definitions and then crashes.)

> Unfortunately, there's immediately another problem; as mentioned by @nrhtr, binaries compiled by swiftc are linked against libdispatch.so without a /nix/store path:

That's strange. I used your `shell.nix` snippet, but added Foundation like so:
```nix
with import <nixpkgs> {}; mkShell.override { stdenv = swift.stdenv; } {
    buildInputs = [
        swift
        swiftPackages.Foundation
    ];
}
```
Then did the following:
```
$ nix-shell --run 'swiftc -' <<< 'import Foundation; print("Hi")'
$ ldd main 
	linux-vdso.so.1 (0x00007ffd27780000)
	libFoundation.so => /nix/store/dyvnpq6aqbgm0v7yxdqm1adnaf5jr8cs-swift-corelibs-foundation-5.8/lib/swift/linux/libFoundation.so (0x00007f9bcbda3000)
	libswiftGlibc.so => /nix/store/zcpg3gb4nv3i2bn9xs607w8rwab4zx5v-swift-5.8-lib/lib/swift/linux/libswiftGlibc.so (0x00007f9bcbd8e000)
	libm.so.6 => /nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libm.so.6 (0x00007f9bcbcae000)
	libpthread.so.0 => /nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libpthread.so.0 (0x00007f9bcbca9000)
	libutil.so.1 => /nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libutil.so.1 (0x00007f9bcbca2000)
	libdl.so.2 => /nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libdl.so.2 (0x00007f9bcbc9d000)
	libswiftDispatch.so => /nix/store/vag67kycn8q6yr7zss991dvyba4vqp9c-swift-corelibs-libdispatch-5.8/lib/libswiftDispatch.so (0x00007f9bcbc6a000)
	libdispatch.so => /nix/store/vag67kycn8q6yr7zss991dvyba4vqp9c-swift-corelibs-libdispatch-5.8/lib/libdispatch.so (0x00007f9bcbc0b000)
	libBlocksRuntime.so => /nix/store/vag67kycn8q6yr7zss991dvyba4vqp9c-swift-corelibs-libdispatch-5.8/lib/libBlocksRuntime.so (0x00007f9bcbc06000)
	libswift_StringProcessing.so => /nix/store/zcpg3gb4nv3i2bn9xs607w8rwab4zx5v-swift-5.8-lib/lib/swift/linux/libswift_StringProcessing.so (0x00007f9bcbb39000)
	libswift_Concurrency.so => /nix/store/zcpg3gb4nv3i2bn9xs607w8rwab4zx5v-swift-5.8-lib/lib/swift/linux/libswift_Concurrency.so (0x00007f9bcbace000)
	libswiftCore.so => /nix/store/zcpg3gb4nv3i2bn9xs607w8rwab4zx5v-swift-5.8-lib/lib/swift/linux/libswiftCore.so (0x00007f9bcb487000)
	libswiftSwiftOnoneSupport.so => /nix/store/zcpg3gb4nv3i2bn9xs607w8rwab4zx5v-swift-5.8-lib/lib/swift/linux/libswiftSwiftOnoneSupport.so (0x00007f9bcb444000)
	libc.so.6 => /nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 (0x00007f9bcb25e000)
	libicuuc.so.73 => /nix/store/a0wi3gpccqkr05g454xazcc7c40s8k5c-icu4c-73.2/lib/libicuuc.so.73 (0x00007f9bcb052000)
	libicui18n.so.73 => /nix/store/a0wi3gpccqkr05g454xazcc7c40s8k5c-icu4c-73.2/lib/libicui18n.so.73 (0x00007f9bcad0a000)
	libicudata.so.73 => /nix/store/a0wi3gpccqkr05g454xazcc7c40s8k5c-icu4c-73.2/lib/libicudata.so.73 (0x00007f9bc8e7c000)
	libgcc_s.so.1 => /nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib/libgcc_s.so.1 (0x00007f9bc8e5b000)
	libstdc++.so.6 => /nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib/libstdc++.so.6 (0x00007f9bc8c33000)
	/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib64/ld-linux-x86-64.so.2 (0x00007f9bcc600000)
	librt.so.1 => /nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/librt.so.1 (0x00007f9bc8c2c000)
	libswift_RegexParser.so => /nix/store/zcpg3gb4nv3i2bn9xs607w8rwab4zx5v-swift-5.8-lib/lib/swift/linux/libswift_RegexParser.so (0x00007f9bc8b09000)
```
Looks okay, I think?
