From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rocm-llvm-llvm` build failure on x86_64-linux as of `cba07817`
Date: Tue, 02 May 2023 03:08:32 +0000
Message-ID: <229394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229394
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Issue description
Build of `rocm-llvm-llvm` failed on x86_64-linux as of cba07817fd7678c4923c6a103b7a804c9e05487c. This is currently breaking `python3Packages.wandb`.

```
error: builder for '/nix/store/rv7zw38g4p9dyrwvj185dwb9gx1s7mbb-rocm-llvm-llvm-5.4.4.drv' failed with exit code 1;
       last 10 log lines:
       > [2029/3027] Linking CXX shared library lib/libLTO.so.15git
       > [2030/3027] Creating library symlink lib/libLTO.so
       > [2031/3027] Building CXX object tools/llvm-lto/CMakeFiles/llvm-lto.dir/llvm-lto.cpp.o
       > [2032/3027] Linking CXX executable bin/llvm-lto
       > FAILED: bin/llvm-lto
       > : && /nix/store/b5mkki8bysygaf7a01jpj88zrxibkrv4-gcc-wrapper-12.2.0/bin/g++ -fPIC -fno-semantic-interposition -fvisibility-inlines-hidden -Werror=date-time -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wno-missing-field-initializers -pedantic -Wno-long-long -Wimplicit-fallthrough -Wno-maybe-uninitialized -Wno-class-memaccess -Wno-redundant-move -Wno-pessimizing-move -Wno-noexcept-type -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wmisleading-indentation -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG -Wl,-rpath-link,/build/source/llvm/build/./lib  -Wl,--gc-sections tools/llvm-lto/CMakeFiles/llvm-lto.dir/llvm-lto.cpp.o -o bin/llvm-lto  -Wl,-rpath,"\$ORIGIN/../lib"  lib/libLLVMAMDGPUAsmParser.a  lib/libLLVMX86AsmParser.a  lib/libLLVMAMDGPUCodeGen.a  lib/libLLVMX86CodeGen.a  lib/libLLVMNVPTXCodeGen.a  lib/libLLVMAMDGPUDesc.a  lib/libLLVMX86Desc.a  lib/libLLVMNVPTXDesc.a  lib/libLLVMAMDGPUInfo.a  lib/libLLVMX86Info.a  lib/libLLVMNVPTXInfo.a  lib/libLLVMBitReader.a  lib/libLLVMBitWriter.a  lib/libLLVMCodeGen.a  lib/libLLVMCore.a  lib/libLLVMIRReader.a  lib/libLLVMipo.a  lib/libLLVMLTO.a  lib/libLLVMMC.a  lib/libLLVMObject.a  lib/libLLVMSupport.a  lib/libLLVMTarget.a  lib/libLLVMAMDGPUUtils.a  lib/libLLVMMIRParser.a  lib/libLLVMMCDisassembler.a  lib/libLLVMGlobalISel.a  lib/libLLVMCFGuard.a  lib/libLLVMAsmPrinter.a  lib/libLLVMSelectionDAG.a  lib/libLLVMCodeGen.a  lib/libLLVMPasses.a  lib/libLLVMTarget.a  lib/libLLVMCoroutines.a  lib/libLLVMipo.a  lib/libLLVMBitWriter.a  lib/libLLVMIRReader.a  lib/libLLVMAsmParser.a  lib/libLLVMVectorize.a  lib/libLLVMFrontendOpenMP.a  lib/libLLVMScalarOpts.a  lib/libLLVMInstrumentation.a  lib/libLLVMAggressiveInstCombine.a  lib/libLLVMInstCombine.a  lib/libLLVMLinker.a  lib/libLLVMExtensions.a  lib/libLLVMObjCARCOpts.a  lib/libLLVMTransformUtils.a  lib/libLLVMAnalysis.a  lib/libLLVMProfileData.a  lib/libLLVMSymbolize.a  lib/libLLVMDebugInfoDWARF.a  lib/libLLVMDebugInfoPDB.a  lib/libLLVMObject.a  lib/libLLVMBitReader.a  lib/libLLVMCore.a  lib/libLLVMRemarks.a  lib/libLLVMBitstreamReader.a  lib/libLLVMMCParser.a  lib/libLLVMMC.a  lib/libLLVMTextAPI.a  lib/libLLVMBinaryFormat.a  lib/libLLVMDebugInfoCodeView.a  lib/libLLVMDebugInfoMSF.a  lib/libLLVMSupport.a  -lrt  -ldl  -lm  /nix/store/mm1kqax5gs35y2623lcn3mkvg1zbwm01-zlib-1.2.13/lib/libz.so  /nix/store/nh47yp2xm0r60hjxfjln9rp3aiipdjy9-ncurses-6.4/lib/libtinfo.so  lib/libLLVMDemangle.a && :
       > /nix/store/ybw485608d7f1yv1v071j2052q64mvla-binutils-2.40/bin/ld: final link failed: No space left on device
       > collect2: error: ld returned 1 exit status
       > [2033/3027] Building CXX object tools/llvm-profdata/CMakeFiles/llvm-profdata.dir/llvm-profdata.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/rv7zw38g4p9dyrwvj185dwb9gx1s7mbb-rocm-llvm-llvm-5.4.4.drv'.
error: 1 dependencies of derivation '/nix/store/al8ks2cgbbhgzrvc8vzyvf4fklly6x84-python3.10-triton-2.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lh0nch4iwjsng46s3nm04a0j3njaxc49-python3.10-torch-2.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bwlsm1jv785wzs7c35c7c6d8991mrbgr-python3.10-wandb-0.15.0.drv' failed to build
```

[full build log](https://github.com/samuela/nixpkgs-upkeep/actions/runs/4856169916)

python3Packages.wandb maintainers cc: @samuela
rocm-llvm-llvm maintainers cc: 
Other cc: n/a

### Steps to reproduce
1. Checkout nixpkgs at commit cba07817fd7678c4923c6a103b7a804c9e05487c
2. Run `nix-build -A rocm-llvm-llvm`

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-1036-azure, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/rwdfm99lm0xki04fd4gi904zskzjqi8w-source`
```

Contents of `~/.config/nixpkgs/config.nix`:
```
{ allowUnfree = true; cudaSupport = true; cudaCapabilities = ["8.0"]; }
```

## Misc.
This issue was automatically generated by [nixpkgs-upkeep](https://github.com/samuela/nixpkgs-upkeep).
- [CI workflow](https://github.com/samuela/nixpkgs-upkeep/actions/runs/4856169916) that created this issue.
- Internal tags: 7216597716457774095 -6045866319382937350

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229394
