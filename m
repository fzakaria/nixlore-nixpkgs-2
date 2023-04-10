From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Mon, 10 Apr 2023 09:26:21 +0000
Message-ID: <223282.c1501602174@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1501602174
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you everyone for your help, with this, LLVM16 is compiling fine on x86_64-linux.
Please by all means, test the latest revision now.

For aarch64-darwin, I see 2 test failures:
```
FAIL: LLVM :: ExecutionEngine/Interpreter/intrinsics.ll (24905 of 47137)
******************** TEST 'LLVM :: ExecutionEngine/Interpreter/intrinsics.ll' FAILED ********************
Script:
--
: 'RUN: at line 1';   /private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/build/bin/lli -jit-kind=mcjit -O0 -force-interpreter < /private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/test/ExecutionEngine/Interpreter/intrinsics.ll
--
Exit Code: 134

Command Output (stderr):
--
LLVM ERROR: Tried to execute an unknown external function: roundevenf
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
Stack dump:
0.      Program arguments: /private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/build/bin/lli -jit-kind=mcjit -O0 -force-interpreter
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  libLLVM.dylib            0x000000010c4f56a0 llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 72
1  libLLVM.dylib            0x000000010c4f45a8 llvm::sys::RunSignalHandlers() + 128
2  libLLVM.dylib            0x000000010c4f5d24 SignalHandler(int) + 320
3  libsystem_platform.dylib 0x00000001ada002a4 _sigtramp + 56
4  libsystem_pthread.dylib  0x00000001ad9d1cec pthread_kill + 288
5  libsystem_c.dylib        0x00000001ad90b2c8 abort + 180
6  libLLVM.dylib            0x000000010c437f00 llvm::report_fatal_error(llvm::Twine const&, bool) + 468
7  libLLVM.dylib            0x000000010dea2d3c llvm::Interpreter::callExternalFunction(llvm::Function*, llvm::ArrayRef<llvm::GenericValue>) + 4264
8  libLLVM.dylib            0x000000010de96f68 llvm::Interpreter::callFunction(llvm::Function*, llvm::ArrayRef<llvm::GenericValue>) + 192
9  libLLVM.dylib            0x000000010de96e2c llvm::Interpreter::visitCallBase(llvm::CallBase&) + 396
10 libLLVM.dylib            0x000000010dea0c20 llvm::Interpreter::run() + 64
11 libLLVM.dylib            0x000000010dea4a7c llvm::Interpreter::runFunction(llvm::Function*, llvm::ArrayRef<llvm::GenericValue>) + 60
12 libLLVM.dylib            0x000000010de7ebfc llvm::ExecutionEngine::runFunctionAsMain(llvm::Function*, std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>> const&, char const* const*) + 1044
13 lli                      0x0000000104f80fc4 main + 9284
14 dyld                     0x00000001ad6a7e50 start + 2544
/private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/build/test/ExecutionEngine/Interpreter/Output/intrinsics.ll.script: line 2: 51722 Abort trap: 6           /private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/build/bin/lli -jit-kind=mcjit -O0 -force-interpreter < /private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/test/ExecutionEngine/Interpreter/intrinsics.ll

--

********************
FAIL: LLVM-Unit :: TargetParser/./TargetParserTests/11/12 (45775 of 47137)
******************** TEST 'LLVM-Unit :: TargetParser/./TargetParserTests/11/12' FAILED ********************
Script(shard):
--
GTEST_OUTPUT=json:/private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/build/unittests/TargetParser/./TargetParserTests-LLVM-Unit-29877-11-12.json GTEST_SHUFFLE=0 GTEST_TOTAL_SHARDS=12 GTEST_SHARD_INDEX=11 /private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/build/unittests/TargetParser/./TargetParserTests
--

Script:
--
/private/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/build/unittests/TargetParser/./TargetParserTests --gtest_filter=HostTest.getMacOSHostVersion
--
/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/unittests/TargetParser/Host.cpp:397: Failure
Expected equality of these values:
  0
  RetCode
    Which is: -1
/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/unittests/TargetParser/Host.cpp:430: Failure
Expected equality of these values:
  runAndGetCommandOutput(SwVersPath, argv, Buffer, Size)
    Which is: false
  true

/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/unittests/TargetParser/Host.cpp:397
Expected equality of these values:
  0
  RetCode
    Which is: -1
/tmp/nix-build-llvm-16.0.1.drv-0/llvm-src-16.0.1/llvm/unittests/TargetParser/Host.cpp:430
Expected equality of these values:
  runAndGetCommandOutput(SwVersPath, argv, Buffer, Size)
    Which is: false
  true


********************
********************
Failed Tests (2):
  LLVM :: ExecutionEngine/Interpreter/intrinsics.ll
  LLVM-Unit :: TargetParser/./TargetParserTests/HostTest/getMacOSHostVersion
```
