From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libclc fails with llvm 14 due to missing header from opencl
Date: Mon, 28 Nov 2022 22:42:26 +0000
Message-ID: <203526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203526
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add an overlay to `nixos-unstable` which changes the default llvm version to 14 (`llvmPackages = llvmPackages_14`).
2. Build `libclc`

### Build log
```
libclc> -- Detecting CXX compiler ABI info - done
libclc> -- Check for working CXX compiler: /nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/g++ - skipped
libclc> -- Detecting CXX compile features
libclc> -- Detecting CXX compile features - done
libclc> LLVM version: 14.0.6
libclc> LLVM system libs: 
libclc> LLVM libs: -lLLVM-14
libclc> LLVM libdir: /nix/store/8q73rj23w9dms6mq2nwijxsj2lqcmz0r-llvm-14.0.6-lib/lib
libclc> LLVM bindir: /nix/store/4gs7pdssnsc1yvz860wacxinmw4vj8p9-llvm-14.0.6/bin
libclc> LLVM ld flags: -L/nix/store/8q73rj23w9dms6mq2nwijxsj2lqcmz0r-llvm-14.0.6-lib/lib
libclc> LLVM cxx flags: -I/nix/store/n0l2l6xp6dxcg4bs3r80vj6gfzwylvg2-llvm-14.0.6-dev/include;-std=c++14;;;-fno-exceptions;-D_GNU_SOURCE;-D__STDC_CONSTANT_MACROS;-D__STDC_FORMAT_MACROS;-D__STDC_LIMIT_MACROS;-fno-rtti;-fno-exceptions
libclc> 
libclc> clang: /nix/store/jdkdm7arb5rqw2cy1lbbfqrar5k9db9y-clang-14.0.6/bin/clang
libclc> llvm-as: /nix/store/4gs7pdssnsc1yvz860wacxinmw4vj8p9-llvm-14.0.6/bin/llvm-as
libclc> llvm-link: /nix/store/4gs7pdssnsc1yvz860wacxinmw4vj8p9-llvm-14.0.6/bin/llvm-link
libclc> opt: /nix/store/4gs7pdssnsc1yvz860wacxinmw4vj8p9-llvm-14.0.6/bin/opt
libclc> llvm-spirv: /nix/store/xvygk2pbw3xwpwp9pn3mrqf0mpyp2km5-SPIRV-LLVM-Translator-14.0.0/bin/llvm-spirv
libclc> 
libclc> -- Check for working CLC compiler: /nix/store/jdkdm7arb5rqw2cy1lbbfqrar5k9db9y-clang-14.0.6/bin/clang
libclc> -- Check for working CLC compiler: /nix/store/jdkdm7arb5rqw2cy1lbbfqrar5k9db9y-clang-14.0.6/bin/clang -- broken
libclc> CMake Error at cmake/CMakeTestCLCCompiler.cmake:40 (message):
libclc>   The CLC compiler
libclc>   "/nix/store/jdkdm7arb5rqw2cy1lbbfqrar5k9db9y-clang-14.0.6/bin/clang" is not
libclc>   able to compile a simple test program.
libclc>   It fails with the following output:
libclc>    Change Dir: /build/source/libclc/build/CMakeFiles/CMakeTmp
libclc>   Run Build
libclc>   Command(s):/nix/store/lfj3vna0mcps3fcjlg5gw4jss05kvgry-ninja-1.11.1/bin/ninja
libclc>   cmTC_f66cc && [1/2] Building CLC object
libclc>   CMakeFiles/cmTC_f66cc.dir/testCLCCompiler.bc
libclc>   FAILED: CMakeFiles/cmTC_f66cc.dir/testCLCCompiler.bc
libclc>   /nix/store/jdkdm7arb5rqw2cy1lbbfqrar5k9db9y-clang-14.0.6/bin/clang -o
libclc>   CMakeFiles/cmTC_f66cc.dir/testCLCCompiler.bc -c
libclc>   /build/source/libclc/build/CMakeFiles/CMakeTmp/testCLCCompiler.cl
libclc>   -emit-llvm
libclc>   <built-in>:1:10: fatal error: 'opencl-c-base.h' file not found
libclc>   #include "opencl-c-base.h"
libclc>            ^~~~~~~~~~~~~~~~~
libclc>   1 error generated.
libclc>   ninja: build stopped: subcommand failed.
libclc>   CMake will not be able to correctly generate this project.
libclc> Call Stack (most recent call first):
libclc>   CMakeLists.txt:125 (enable_language)
libclc> 
libclc> -- Configuring incomplete, errors occurred!
libclc> See also "/build/source/libclc/build/CMakeFiles/CMakeOutput.log".
libclc> See also "/build/source/libclc/build/CMakeFiles/CMakeError.log".
error: builder for '/nix/store/nkfjxk9kyb8y1la11r66c0apcpk5mjr1-libclc-12.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   CMakeLists.txt:125 (enable_language)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/libclc/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/libclc/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/nkfjxk9kyb8y1la11r66c0apcpk5mjr1-libclc-12.0.1.drv'.
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@Mindavi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.3848.c132d0837df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(ross): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203526
