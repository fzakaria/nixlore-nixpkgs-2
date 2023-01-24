From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 17:04:55 +0000
Message-ID: <212328.rc1085628058@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085628058
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,182 @@
> [...]
> +  '';
> +
> +  ## TODO: add more builds and possibly better cross-compiling
> +  buildPhase = ''
> +    cd $out/lib/flutter/$runtimeMode
> +
> +    echo "Building flatc"
> +    ninja flatc -j$NIX_BUILD_CORES

with

```nix
{
    binaryFixes = [
      "src/third_party/dart/tools/sdks/dart-sdk/bin/dart"
      "src/flutter/third_party/gn/gn"
      "src/buildtools/linux-x64/clang/bin/clang"
      "src/buildtools/linux-x64/clang/bin/clang++"
    ];
```

ninja fails with

```
Building flatc
[88/88] LINK ./flatc
FAILED: flatc exe.unstripped/flatc 
../../../../../../../build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/buildtools/linux-x64/clang/bin/clang++ -Wl,--fatal-warnings -m64 -fPIC -Wl,-z,noexecstack -Wl,-z,now -Wl,-z,relro -Wl,-z,defs -pthread --sysroot=/build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/build/linux/debian_sid_amd64-sysroot -L/build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/build/linux/debian_sid_amd64-sysroot/usr/local/lib/x86_64-linux-gnu\ -Wl,-rpath-link=/build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/build/linux/debian_sid_amd64-sysroot/usr/local/lib/x86_64-linux-gnu\ -L/build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/build/linux/debian_sid_amd64-sysroot/lib/x86_64-linux-gnu\ -Wl,-rpath-link=/build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/build/linux/debian_sid_amd64-sysroot/lib/x86_64-linux-gnu\ -L/build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/build/linux/debian_sid_amd64-sysroot/usr/lib/x86_64-linux-gnu\ -Wl,-rpath-link=/build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/build/linux/debian_sid_amd64-sysroot/usr/lib/x86_64-linux-gnu -Wl,-O2 -Wl,--gc-sections -Wl,--as-needed -Wl,-rpath=\$ORIGIN/ -Wl,-rpath-link= -Wl,--disable-new-dtags  -o ./exe.unstripped/flatc -Wl,--build-id=sha1 -Wl,--start-group @./flatc.rsp  -Wl,--end-group  -ldl  && ../../../../../../../build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/buildtools/linux-x64/clang/bin/llvm-objcopy --strip-all ./exe.unstripped/flatc ./flatc
clang-15: error: unable to execute command: Executable "ld" doesn't exist!
```

binaries in flutter's clang:

```
ls $out/src/buildtools/linux-x64/clang/bin

analyze-build             ld64.lld              llvm-objdump
clang                     lld                   llvm-otool
clang++                   lld-link              llvm-pdbutil
clang-15                  llvm-ar               llvm-profdata
clang-apply-replacements  llvm-bolt             llvm-ranlib
clang-cl                  llvm-cov              llvm-rc
clang-cpp                 llvm-cxxfilt          llvm-readelf
clang-doc                 llvm-debuginfod-find  llvm-readobj
clang-format              llvm-dlltool          llvm-size
clang-include-fixer       llvm-dwarfdump        llvm-strip
clang-refactor            llvm-dwp              llvm-symbolizer
clang-scan-deps           llvm-gsymutil         llvm-undname
clang-tidy                llvm-ifs              llvm-xray
clangd                    llvm-lib              run-clang-tidy
dsymutil                  llvm-libtool-darwin   sancov
find-all-symbols          llvm-lipo             scan-build-py
git-clang-format          llvm-mt               wasm-ld
intercept-build           llvm-nm
ld.lld                    llvm-objcopy
```

also:
`ninja` should be `TERM=dumb ninja`
