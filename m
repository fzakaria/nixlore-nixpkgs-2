From: "soulomoon" <soulomoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell error for minimal haskell project, even though nix-build is fine in aarch64-darwin
Date: Sun, 28 Nov 2021 17:35:18 +0000
Message-ID: <147739.c981122983@nixpkgs.nixlore.dev>
In-Reply-To: <147739@nixpkgs.nixlore.dev>
References: <147739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147739#issuecomment-981122983
X-GitHub-Login: soulomoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forcing broken with `export NIXPKGS_ALLOW_BROKEN=1`
result in 
```
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/1k6jvaqpqd2zadf0vqy24nprkpbp065v-compiler-rt-libc-9.0.1.drv' failed with exit code 2;
       last 10 log lines:
       > [ 75%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clear_cache.c.o
       > [ 75%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingPlatformDarwin.c.o
       > [ 75%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfiling.c.o
       > [ 75%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingBuffer.c.o
       > [ 75%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingWriter.c.o
       > [ 75%] Linking C static library libclang_rt.builtins_arm64_osx.a
       > [ 76%] Linking C static library libclang_rt.cc_kext_arm64_osx.a
       > [ 76%] Built target clang_rt.builtins_arm64_osx
       > [ 76%] Built target clang_rt.cc_kext_arm64_osx
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/1k6jvaqpqd2zadf0vqy24nprkpbp065v-compiler-rt-libc-9.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/065sd77gg1isx8knyg2n2sgl65q54zy8-clang-wrapper-9.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p7djf1n81i3qsnhi9fdbc4zhrgzb6iqv-ghc-8.10.7-with-packages.drv' failed to buil
```
