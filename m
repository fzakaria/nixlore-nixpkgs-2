From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fpc for darwin
Date: Thu, 30 Sep 2021 04:15:57 +0000
Message-ID: <108532.c930767545@nixpkgs.nixlore.dev>
In-Reply-To: <108532@nixpkgs.nixlore.dev>
References: <108532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108532#issuecomment-930767545
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried but at this point I'm burned out. Diff: https://gist.github.com/cyounkins/4ddcc30e742993e2330081d9e3fa8b09

With the diff, the binary bootstrap appears to be downloaded and extracted correctly. It then fails rebuilding fpc during the linking phase, unable to find CoreFoundation for some reason. This was on Intel macOS 10.14.
```
External command "/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/compiler/ppcx64 -Tdarwin -FEbin/x86_64-darwin -FUunits/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/rtl/units/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/packages/fcl-base/units/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/packages/univint/units/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/packages/fcl-res/units/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/packages/rtl-objpas/units/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/packages/paszlib/units/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/packages/hash/units/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/packages/fcl-json/units/x86_64-darwin/ -Fu/private/tmp/nix-build-fpc-3.2.0.drv-0/fpcbuild-3.2.0/fpcsrc/packages/rtl-extra/units/x86_64-darwin/ -Ur -Xs -O2 -n -Xs -dx86_64 -dRELEASE -viq ptop.pp" failed with exit code 256. Console output:
Target OS: Darwin for x86_64
Compiling ptop.pp
Writing Resource String Table file: ptop.rsj
Assembling ptop
Linking bin/x86_64-darwin/ptop
An error occurred while linking
Error: Error while linking
Fatal: There were 1 errors compiling module, stopping
Fatal: Compilation aborted
clang-7: warning: argument unused during compilation: '-fstack-protector-strong' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '--param ssp-buffer-size=4' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-D _FORTIFY_SOURCE=2' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-idirafter /nix/store/1q7v8w1jyvjr80ax0j98bi7ayjnxlskj-Libsystem-1238.60.2/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-F/nix/store/mfcj1205jzrffs5xwm8xg2labs0x2ghc-apple-framework-CoreFoundation/Library/Frameworks' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-frandom-seed=6lcl4rj5vp' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/lxfkf3grpq8yr3ijigw0ghvark64y3cy-libcxx-7.1.0-dev/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/ysfbk23xww758634g7in8r82ysyss47b-libcxxabi-7.1.0-dev/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/scxnp2b05wax17xqmfhy7sc0lzhkwiwb-compiler-rt-libc-7.1.0-dev/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/gvvl9z2aq6wc0x8jcxpva1x3m3fy095d-gawk-5.1.0/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/5vaznxm4dw6hfjd7wzkd4s3brkm0ycs5-libiconv-50/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-iframework /nix/store/mfcj1205jzrffs5xwm8xg2labs0x2ghc-apple-framework-CoreFoundation/Library/Frameworks' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-iframework /nix/store/ixf2h3ixf3jbwfslbs34ps5ybp4ya17c-swift-corefoundation/Library/Frameworks' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/lxfkf3grpq8yr3ijigw0ghvark64y3cy-libcxx-7.1.0-dev/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/ysfbk23xww758634g7in8r82ysyss47b-libcxxabi-7.1.0-dev/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/scxnp2b05wax17xqmfhy7sc0lzhkwiwb-compiler-rt-libc-7.1.0-dev/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/gvvl9z2aq6wc0x8jcxpva1x3m3fy095d-gawk-5.1.0/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-isystem /nix/store/5vaznxm4dw6hfjd7wzkd4s3brkm0ycs5-libiconv-50/include' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-iframework /nix/store/mfcj1205jzrffs5xwm8xg2labs0x2ghc-apple-framework-CoreFoundation/Library/Frameworks' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-iframework /nix/store/ixf2h3ixf3jbwfslbs34ps5ybp4ya17c-swift-corefoundation/Library/Frameworks' [-Wunused-command-line-argument]
ld: framework not found CoreFoundation
```
