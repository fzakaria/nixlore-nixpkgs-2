From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 03 Mar 2021 21:47:31 +0000
Message-ID: <105026.c790083837@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-790083837
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something isn't right with `as`:

```
$ /nix/store/msy6hv0z8kwnbvi1d0qrmm0zb593ifwb-clang-wrapper-11.1.0/bin/as --version
/nix/store/msy6hv0z8kwnbvi1d0qrmm0zb593ifwb-clang-wrapper-11.1.0/bin/as: assembler (/nix/store/86h4hjm3a0i2d3rzdbg9y31d96244y05-cctools-port-949.0.1/libexec/as/arm64/as or /nix/store/86h4hjm3a0i2d3rzdbg9y31d96244y05-cctools-port-949.0.1/libexec/as/arm64/as) for architecture arm64 not installed
Installed assemblers are:
/nix/store/86h4hjm3a0i2d3rzdbg9y31d96244y05-cctools-port-949.0.1/libexec/as/ppc64/as for architecture ppc64
/nix/store/86h4hjm3a0i2d3rzdbg9y31d96244y05-cctools-port-949.0.1/libexec/as/x86_64/as for architecture x86_64
/nix/store/86h4hjm3a0i2d3rzdbg9y31d96244y05-cctools-port-949.0.1/libexec/as/ppc/as for architecture ppc
/nix/store/86h4hjm3a0i2d3rzdbg9y31d96244y05-cctools-port-949.0.1/libexec/as/i386/as for architecture i386
/nix/store/86h4hjm3a0i2d3rzdbg9y31d96244y05-cctools-port-949.0.1/libexec/as/arm/as for architecture arm
```

Compare this to Apple's:

```
$ /usr/bin/as -v
Apple clang version 12.0.0 (clang-1200.0.32.29)
Target: arm64-apple-darwin20.3.0
Thread model: posix
InstalledDir: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin
 "/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang" -cc1as -triple arm64-apple-macosx11.0.0 -filetype obj -main-file-name - -target-cpu vortex -target-feature +v8.3a -target-feature +fp-armv8 -target-feature +neon -target-feature +crc -target-feature +crypto -target-feature +fullfp16 -target-feature +ras -target-feature +lse -target-feature +rdm -target-feature +rcpc -target-feature +zcm -target-feature +zcz -target-feature +sha2 -target-feature +aes -fdebug-compilation-dir /Users/ivan/projects/nixpkgs -dwarf-debug-producer "Apple clang version 12.0.0 (clang-1200.0.32.29)" -dwarf-version=4 -mrelocation-model pic -o a.out -
```

It seems that `cctools` from Xcode are newer (not available [here](https://opensource.apple.com/source/cctools/)):

```
$ /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/libexec/as/x86_64/as -v
Apple Inc version cctools-977.1, GNU assembler version 1.38
```

But they don't include arm64 either:

```
$ ls -l /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/libexec/as
total 0
drwxr-xr-x  3 root  wheel  96 Jan  8 15:54 arm
drwxr-xr-x  3 root  wheel  96 Jan  8 15:54 i386
drwxr-xr-x  3 root  wheel  96 Jan  8 15:54 x86_64
```

For ocaml I was able to work around it in #114525, but it seems like it should be fixed somehow.
