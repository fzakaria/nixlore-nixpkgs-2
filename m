From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Wed, 31 Dec 2025 13:52:38 +0000
Message-ID: <205690.c3702249443@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3702249443
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the build logs: [output.log](https://gist.githubusercontent.com/Sigmanificient/ac52a154b579133bd4c25e68d39d41e1/raw/ba02411d4e89fa34c0b297164dade00c6d2d2c4e/output.log)

Built using:
```
nom-build -E '(import ./. { config.structuredAttrsByDefault = true; }).clang'
```

Last few lines:
```
FAILED: [code=1] bin/clang-tidy 
: && /nix/store/sdhdcs9bsvpqvr0saw9zaslbf1bbaa50-gcc-wrapper-14.3.0/bin/g++ -fPIC -fno-semantic-interposition -fvisibility-inlines-hidden -Werror=date-time -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wno-missing-field-initializers -Wimplicit-fallthrough -Wno-nonnull -Wno-class-memaccess -Wno-redundant-move -Wno-pessimizing-move -Wno-noexcept-type -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wno-misleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -ffunction-sections -fdata-sections -fno-common -Woverloaded-virtual -pedantic -Wno-long-long -O3 -DNDEBUG -Wl,--export-dynamic -rdynamic  -Wl,-rpath-link,/build/clang-src-21.1.2/clang/build/./lib   -Wl,--dependency-file=tools/extra/clang-tidy/tool/CMakeFiles/clang-tidy.dir/link.d tools/extra/clang-tidy/tool/CMakeFiles/clang-tidy.dir/ClangTidyToolMain.cpp.o -o bin/clang-tidy  -Wl,-rpath,"\$ORIGIN/../lib:/nix/store/dw87dnk7fhgyqr8bp3plqpm02scsy15s-llvm-21.1.2-lib/lib:/build/clang-src-21.1.2/clang/build/lib:"  lib/libclangTidy.a  lib/libclangTidyMain.a  lib/libclangTidyAndroidModule.a  lib/libclangTidyAbseilModule.a  lib/libclangTidyAlteraModule.a  lib/libclangTidyBoostModule.a  lib/libclangTidyBugproneModule.a  lib/libclangTidyCERTModule.a  lib/libclangTidyConcurrencyModule.a  lib/libclangTidyCppCoreGuidelinesModule.a  lib/libclangTidyDarwinModule.a  lib/libclangTidyFuchsiaModule.a  lib/libclangTidyGoogleModule.a  lib/libclangTidyHICPPModule.a  lib/libclangTidyLinuxKernelModule.a  lib/libclangTidyLLVMModule.a  lib/libclangTidyLLVMLibcModule.a  lib/libclangTidyMiscModule.a  lib/libclangTidyModernizeModule.a  lib/libclangTidyObjCModule.a  lib/libclangTidyOpenMPModule.a  lib/libclangTidyPerformanceModule.a  lib/libclangTidyPortabilityModule.a  lib/libclangTidyReadabilityModule.a  lib/libclangTidyZirconModule.a  lib/libclangTidyMPIModule.a  lib/libclangTidyCppCoreGuidelinesModule.a  lib/libclangTidyBugproneModule.a  lib/libclangTidyGoogleModule.a  lib/libclangTidyMiscModule.a  lib/libclangIncludeCleaner.a  lib/libclangTidyModernizeModule.a  lib/libclangTidyPerformanceModule.a  lib/libclangTidyReadabilityModule.a  lib/libclangTidyUtils.a  lib/libclangTidy.a  lib/libclang-cpp.so.21.1  /nix/store/dw87dnk7fhgyqr8bp3plqpm02scsy15s-llvm-21.1.2-lib/lib/libLLVM.so.21.1 && :
/nix/store/rmkn0mlvik5p9sabz6xixxnlcygqwlsm-binutils-wrapper-2.44/bin/ld: line 273:  6898 Killed                     /nix/store/zy0q9wwcm1645n9s4y1h40wbjgi1d9ip-binutils-2.44/bin/ld ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
collect2: error: ld returned 137 exit status
```
