From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.apple_sdk.sdk doesn't exist on aarch64
Date: Wed, 28 Jul 2021 13:41:29 +0000
Message-ID: <131791.c888318883@nixpkgs.nixlore.dev>
In-Reply-To: <131791@nixpkgs.nixlore.dev>
References: <131791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131791#issuecomment-888318883
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: With the patch it was able to recompile the toolchain (llvm, clang, etc) and got all the way up to compiling library dependencies before it failed. There's clearly more work to be done before `webkitgtk` is up and running, but it looks like this is on the right track!

```
ld: file not found: /nix/store/qmql2qgm802z6w0vhajjqd3dwrkviihh-clang-wrapper-11.1.0/resource-root/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [gme/CMakeFiles/gme.dir/build.make:778: gme/libgme.0.6.3.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:153: gme/CMakeFiles/gme.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
error: builder for '/nix/store/xfl1xbv6g04ffq6x378d2dhjgqg2frpc-libgme-0.6.3.drv' failed with exit code 2;
       last 10 log lines:
       > clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
       > 16 warnings generated.
       > 1 warning generated.
       > 16 warnings generated.
       > [100%] Linking CXX shared library libgme.dylib
       > ld: file not found: /nix/store/qmql2qgm802z6w0vhajjqd3dwrkviihh-clang-wrapper-11.1.0/resource-root/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [gme/CMakeFiles/gme.dir/build.make:778: gme/libgme.0.6.3.dylib] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:153: gme/CMakeFiles/gme.dir/all] Error 2
       > make: *** [Makefile:149: all] Error 2
       For full logs, run 'nix log /nix/store/xfl1xbv6g04ffq6x378d2dhjgqg2frpc-libgme-0.6.3.drv'.
error: 1 dependencies of derivation '/nix/store/rhyisnyni6naq0ww3yxpij7g4jwc6cc0-gst-plugins-bad-1.18.2.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-curl-7.76.1.drv-0/curl-7.76.1': Directory not empty
error (ignored): error: cannot unlink '/private/tmp/nix-build-llvm-12.0.1.drv-1/llvm-12.0.1.src/test': Directory not empty
error: 1 dependencies of derivation '/nix/store/jni7q096z84iyy68n1wij0435x257fg4-webkitgtk-2.32.3.drv' failed to build
```
