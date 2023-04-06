From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mrustc: 0.9 -> 0.10
Date: Thu, 06 Apr 2023 09:31:40 +0000
Message-ID: <224970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224970
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

And switch from Rust 1.29 to 1.54, as this is the top version supported by mrustc.

Addresses https://github.com/NixOS/nixpkgs/issues/44372#issuecomment-1497723466 (cc @RaitoBezarius)

This fails to build on my machine, with this error:
```
(171/175) BUILDING rustc_privacy v0.0.0
> /nix/store/54w5f18vb7xy2frx5i091q77l2zaz76x-mrustc-0.10/bin/mrustc rustc-1.54.0-src/compiler/rustc_privacy/src/lib.rs -o output-1.54.0/rustc-build/librustc_privacy.rlib --crate-name rustc_privacy --crate-type rlib -C emit-depfile=output-1.54.0/rustc-build/librustc_privacy.rlib.d --crate-tag 0_0_0 -g --cfg debug_assertions -O -L output-1.54.0 -L output-1.54.0/rustc-build --edition 2018 --extern rustc_middle=output-1.54.0/rustc-build/librustc_middle.rlib --extern rustc_attr=output-1.54.0/rustc-build/librustc_attr.rlib --extern rustc_errors=output-1.54.0/rustc-build/librustc_errors.rlib --extern rustc_hir=output-1.54.0/rustc-build/librustc_hir.rlib --extern rustc_typeck=output-1.54.0/rustc-build/librustc_typeck.rlib --extern rustc_session=output-1.54.0/rustc-build/librustc_session.rlib --extern rustc_span=output-1.54.0/rustc-build/librustc_span.rlib --extern rustc_data_structures=output-1.54.0/rustc-build/librustc_data_structures.rlib --extern rustc_trait_selection=output-1.54.0/rustc-build/librustc_trait_selection.rlib --extern tracing=output-1.54.0/rustc-build/libtracing-0_1_26_H30002.rlib
(172/175) BUILDING rustc_interface v0.0.0 with features [llvm,rustc_codegen_llvm]
> /nix/store/54w5f18vb7xy2frx5i091q77l2zaz76x-mrustc-0.10/bin/mrustc rustc-1.54.0-src/compiler/rustc_interface/src/lib.rs -o output-1.54.0/rustc-build/librustc_interface.rlib --crate-name rustc_interface --crate-type rlib -C emit-depfile=output-1.54.0/rustc-build/librustc_interface.rlib.d --crate-tag 0_0_0_H3 -g --cfg debug_assertions -O -L output-1.54.0 -L output-1.54.0/rustc-build --cfg feature="llvm" --cfg feature="rustc_codegen_llvm" --edition 2018 --extern libc=output-1.54.0/rustc-build/liblibc-0_2_95_H20.rlib --extern tracing=output-1.54.0/rustc-build/libtracing-0_1_26_H30002.rlib --extern rustc_rayon_core=output-1.54.0/rustc-build/librustc_rayon_core-0_3_1.rlib --extern rayon=output-1.54.0/rustc-build/librustc_rayon-0_3_1.rlib --extern smallvec=output-1.54.0/rustc-build/libsmallvec-1_6_1_H12.rlib --extern rustc_ast=output-1.54.0/rustc-build/librustc_ast.rlib --extern rustc_attr=output-1.54.0/rustc-build/librustc_attr.rlib --extern rustc_builtin_macros=output-1.54.0/rustc-build/librustc_builtin_macros.rlib --extern rustc_expand=output-1.54.0/rustc-build/librustc_expand.rlib --extern rustc_parse=output-1.54.0/rustc-build/librustc_parse.rlib --extern rustc_session=output-1.54.0/rustc-build/librustc_session.rlib --extern rustc_span=output-1.54.0/rustc-build/librustc_span.rlib --extern rustc_serialize=output-1.54.0/rustc-build/librustc_serialize.rlib --extern rustc_middle=output-1.54.0/rustc-build/librustc_middle.rlib --extern rustc_ast_lowering=output-1.54.0/rustc-build/librustc_ast_lowering.rlib --extern rustc_ast_passes=output-1.54.0/rustc-build/librustc_ast_passes.rlib --extern rustc_incremental=output-1.54.0/rustc-build/librustc_incremental.rlib --extern rustc_traits=output-1.54.0/rustc-build/librustc_traits.rlib --extern rustc_data_structures=output-1.54.0/rustc-build/librustc_data_structures.rlib --extern rustc_codegen_ssa=output-1.54.0/rustc-build/librustc_codegen_ssa.rlib --extern rustc_symbol_mangling=output-1.54.0/rustc-build/librustc_symbol_mangling.rlib --extern rustc_codegen_llvm=output-1.54.0/rustc-build/librustc_codegen_llvm.rlib --extern rustc_hir=output-1.54.0/rustc-build/librustc_hir.rlib --extern rustc_index=output-1.54.0/rustc-build/librustc_index.rlib --extern rustc_metadata=output-1.54.0/rustc-build/librustc_metadata.rlib --extern rustc_mir=output-1.54.0/rustc-build/librustc_mir.rlib --extern rustc_mir_build=output-1.54.0/rustc-build/librustc_mir_build.rlib --extern rustc_passes=output-1.54.0/rustc-build/librustc_passes.rlib --extern rustc_typeck=output-1.54.0/rustc-build/librustc_typeck.rlib --extern rustc_lint=output-1.54.0/rustc-build/librustc_lint.rlib --extern rustc_errors=output-1.54.0/rustc-build/librustc_errors.rlib --extern rustc_plugin_impl=output-1.54.0/rustc-build/librustc_plugin_impl.rlib --extern rustc_privacy=output-1.54.0/rustc-build/librustc_privacy.rlib --extern rustc_query_impl=output-1.54.0/rustc-build/librustc_query_impl.rlib --extern rustc_resolve=output-1.54.0/rustc-build/librustc_resolve.rlib --extern rustc_trait_selection=output-1.54.0/rustc-build/librustc_trait_selection.rlib --extern rustc_ty_utils=output-1.54.0/rustc-build/librustc_ty_utils.rlib --extern tempfile=output-1.54.0/rustc-build/libtempfile-3_2_0.rlib
(173/175) BUILDING rustc_driver v0.0.0 with features [llvm]
> /nix/store/54w5f18vb7xy2frx5i091q77l2zaz76x-mrustc-0.10/bin/mrustc rustc-1.54.0-src/compiler/rustc_driver/src/lib.rs -o output-1.54.0/rustc-build/librustc_driver.rlib --crate-name rustc_driver --crate-type rlib -C emit-depfile=output-1.54.0/rustc-build/librustc_driver.rlib.d --crate-tag 0_0_0_H1 -g --cfg debug_assertions -O -L output-1.54.0 -L output-1.54.0/rustc-build --cfg feature="llvm" --edition 2018 --extern libc=output-1.54.0/rustc-build/liblibc-0_2_95_H20.rlib --extern atty=output-1.54.0/rustc-build/libatty-0_2_14.rlib --extern tracing=output-1.54.0/rustc-build/libtracing-0_1_26_H30002.rlib --extern tracing_subscriber=output-1.54.0/rustc-build/libtracing_subscriber-0_2_18_H7ffff.rlib --extern tracing_tree=output-1.54.0/rustc-build/libtracing_tree-0_1_9_H1.rlib --extern rustc_middle=output-1.54.0/rustc-build/librustc_middle.rlib --extern rustc_ast_pretty=output-1.54.0/rustc-build/librustc_ast_pretty.rlib --extern rustc_target=output-1.54.0/rustc-build/librustc_target.rlib --extern rustc_lint=output-1.54.0/rustc-build/librustc_lint.rlib --extern rustc_data_structures=output-1.54.0/rustc-build/librustc_data_structures.rlib --extern rustc_errors=output-1.54.0/rustc-build/librustc_errors.rlib --extern rustc_feature=output-1.54.0/rustc-build/librustc_feature.rlib --extern rustc_hir=output-1.54.0/rustc-build/librustc_hir.rlib --extern rustc_hir_pretty=output-1.54.0/rustc-build/librustc_hir_pretty.rlib --extern rustc_metadata=output-1.54.0/rustc-build/librustc_metadata.rlib --extern rustc_mir=output-1.54.0/rustc-build/librustc_mir.rlib --extern rustc_parse=output-1.54.0/rustc-build/librustc_parse.rlib --extern rustc_plugin_impl=output-1.54.0/rustc-build/librustc_plugin_impl.rlib --extern rustc_save_analysis=output-1.54.0/rustc-build/librustc_save_analysis.rlib --extern rustc_codegen_ssa=output-1.54.0/rustc-build/librustc_codegen_ssa.rlib --extern rustc_session=output-1.54.0/rustc-build/librustc_session.rlib --extern rustc_error_codes=output-1.54.0/rustc-build/librustc_error_codes.rlib --extern rustc_interface=output-1.54.0/rustc-build/librustc_interface.rlib --extern rustc_serialize=output-1.54.0/rustc-build/librustc_serialize.rlib --extern rustc_ast=output-1.54.0/rustc-build/librustc_ast.rlib --extern rustc_span=output-1.54.0/rustc-build/librustc_span.rlib --extern rustc_mir_build=output-1.54.0/rustc-build/librustc_mir_build.rlib --extern rustc_typeck=output-1.54.0/rustc-build/librustc_typeck.rlib
BUILDING rustc_main from rustc-main v0.0.0 with features [llvm]
> /nix/store/54w5f18vb7xy2frx5i091q77l2zaz76x-mrustc-0.10/bin/mrustc rustc-1.54.0-src/compiler/rustc/src/main.rs -o output-1.54.0/rustc-build/rustc_main --crate-name rustc_main --crate-type bin -C emit-depfile=output-1.54.0/rustc-build/rustc_main.d --crate-tag 0_0_0_H2 -g --cfg debug_assertions -O -L output-1.54.0 -L output-1.54.0/rustc-build --cfg feature="llvm" --edition 2018 --extern rustc_driver=output-1.54.0/rustc-build/librustc_driver.rlib --extern rustc_codegen_ssa=output-1.54.0/rustc-build/librustc_codegen_ssa.rlib
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: warning: x86_64.o: missing .note.GNU-stack section implies executable stack
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/5i7p4ls89a87lw5sz7fydkg9xim4izxj-llvm-12.0.1-lib/lib/libLLVMX86CodeGen.a(X86WinEHState.cpp.o): in function `void std::deque<llvm::BasicBlock*, std::allocator<llvm::BasicBlock*> >::_M_push_back_aux<llvm::BasicBlock* const&>(llvm::BasicBlock* const&)':
(.text._ZNSt5dequeIPN4llvm10BasicBlockESaIS2_EE16_M_push_back_auxIJRKS2_EEEvDpOT_[_ZNSt5dequeIPN4llvm10BasicBlockESaIS2_EE16_M_push_back_auxIJRKS2_EEEvDpOT_]+0x207): undefined reference to `std::__throw_bad_array_new_length()'
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/5i7p4ls89a87lw5sz7fydkg9xim4izxj-llvm-12.0.1-lib/lib/libLLVMX86CodeGen.a(X86FloatingPoint.cpp.o): in function `(anonymous namespace)::FPS::runOnMachineFunction(llvm::MachineFunction&) [clone .part.0]':
(.text._ZN12_GLOBAL__N_13FPS20runOnMachineFunctionERN4llvm15MachineFunctionE.part.0+0xc49): undefined reference to `std::__throw_bad_array_new_length()'
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/5i7p4ls89a87lw5sz7fydkg9xim4izxj-llvm-12.0.1-lib/lib/libLLVMX86CodeGen.a(X86InstrInfo.cpp.o): in function `llvm::X86InstrInfo::getOutliningCandidateInfo(std::vector<llvm::outliner::Candidate, std::allocator<llvm::outliner::Candidate> >&) const':
(.text._ZNK4llvm12X86InstrInfo25getOutliningCandidateInfoERSt6vectorINS_8outliner9CandidateESaIS3_EE+0x8a6): undefined reference to `std::__throw_bad_array_new_length()'
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/5i7p4ls89a87lw5sz7fydkg9xim4izxj-llvm-12.0.1-lib/lib/libLLVMX86CodeGen.a(X86LoadValueInjectionLoadHardening.cpp.o): in function `(anonymous namespace)::X86LoadValueInjectionLoadHardeningPass::getGadgetGraph(llvm::MachineFunction&, llvm::MachineLoopInfo const&, llvm::MachineDominatorTree const&, llvm::MachineDominanceFrontier const&) const::{lambda(llvm::rdf::NodeAddr<llvm::rdf::DefNode*>)#2}::operator()(llvm::rdf::NodeAddr<llvm::rdf::DefNode*>) const::{lambda(llvm::rdf::NodeAddr<llvm::rdf::DefNode*>)#1}::operator()(llvm::rdf::NodeAddr<llvm::rdf::DefNode*>) const':
(.text._ZZZNK12_GLOBAL__N_138X86LoadValueInjectionLoadHardeningPass14getGadgetGraphERN4llvm15MachineFunctionERKNS1_15MachineLoopInfoERKNS1_20MachineDominatorTreeERKNS1_24MachineDominanceFrontierEENKUlNS1_3rdf8NodeAddrIPNSD_7DefNodeEEEE0_clESH_ENKUlSH_E_clESH_+0x1aba): undefined reference to `std::__throw_bad_array_new_length()'
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/5i7p4ls89a87lw5sz7fydkg9xim4izxj-llvm-12.0.1-lib/lib/libLLVMRISCVCodeGen.a(RISCVInstrInfo.cpp.o): in function `llvm::RISCVInstrInfo::getOutliningCandidateInfo(std::vector<llvm::outliner::Candidate, std::allocator<llvm::outliner::Candidate> >&) const':
(.text._ZNK4llvm14RISCVInstrInfo25getOutliningCandidateInfoERSt6vectorINS_8outliner9CandidateESaIS3_EE+0x72a): undefined reference to `std::__throw_bad_array_new_length()'
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/5i7p4ls89a87lw5sz7fydkg9xim4izxj-llvm-12.0.1-lib/lib/libLLVMPowerPCCodeGen.a(PPCInstrInfo.cpp.o):(.text._ZZNK4llvm12PPCInstrInfo28shouldReduceRegisterPressureEPNS_17MachineBasicBlockEPNS_17RegisterClassInfoEENKUlS2_E_clES2_+0x4a8): more undefined references to `std::__throw_bad_array_new_length()' follow
collect2: error: ld returned 1 exit status
C Compiler failed to execute - error code 256
Process exited with non-zero exit status 1
FAILING COMMAND:  /nix/store/54w5f18vb7xy2frx5i091q77l2zaz76x-mrustc-0.10/bin/mrustc rustc-1.54.0-src/compiler/rustc/src/main.rs -o output-1.54.0/rustc-build/rustc_main --crate-name rustc_main --crate-type bin -C emit-depfile=output-1.54.0/rustc-build/rustc_main.d --crate-tag 0_0_0_H2 -g --cfg debug_assertions -O -L output-1.54.0 -L output-1.54.0/rustc-build --cfg feature="llvm" --edition 2018 --extern rustc_driver=output-1.54.0/rustc-build/librustc_driver.rlib --extern rustc_codegen_ssa=output-1.54.0/rustc-build/librustc_codegen_ssa.rlib
BUILD FAILED
```
but it already failed with this error before this patch (though it did within 10 min instead of an hour), and I don't see how to fix it. Help welcome.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224970
base-commit: 6bf4cde63f78b2d58346d2574beb6c49c23ff247
