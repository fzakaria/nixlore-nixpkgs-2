From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker error for atomic functions on aarch64-linux
Date: Tue, 15 Nov 2022 18:14:29 +0000
Message-ID: <201254.c1315694433@nixpkgs.nixlore.dev>
In-Reply-To: <201254@nixpkgs.nixlore.dev>
References: <201254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201254#issuecomment-1315694433
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this also makes building llvm fail on aarch64-linux:
```
...
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc18IRSpeculationLayer4emitESt10unique_ptrINS0_29MaterializationResponsibil
ityESt14default_deleteIS3_EENS0_16ThreadSafeModuleE+0x2e4): undefined reference to `__aarch64_ldadd8_acq_rel'                                                                 
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc18IRSpeculationLayer4emitESt10unique_ptrINS0_29MaterializationResponsibil
ityESt14default_deleteIS3_EENS0_16ThreadSafeModuleE+0x390): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                 
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc18IRSpeculationLayer4emitESt10unique_ptrINS0_29MaterializationResponsibil
ityESt14default_deleteIS3_EENS0_16ThreadSafeModuleE+0x3a0): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                 
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc18IRSpeculationLayer4emitESt10unique_ptrINS0_29MaterializationResponsibil
ityESt14default_deleteIS3_EENS0_16ThreadSafeModuleE+0x3b0): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                 
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc18IRSpeculationLayer4emitESt10unique_ptrINS0_29MaterializationResponsibil
ityESt14default_deleteIS3_EENS0_16ThreadSafeModuleE+0x3d8): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                 
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc18IRSpeculationLayer4emitESt10unique_ptrINS0_29MaterializationResponsibil
ityESt14default_deleteIS3_EENS0_16ThreadSafeModuleE+0x3e8): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                 
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: ../../lib/libLLVMOrcJIT.a(Speculation.cpp.o):Speculation.cpp:(.text._ZN4llvm3orc18IRSpeculationLayer4emitESt
10unique_ptrINS0_29MaterializationResponsibilityESt14default_deleteIS3_EENS0_16ThreadSafeModuleE+0x3f8): more undefined references to `__aarch64_ldadd4_acq_rel' follow       
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: ../../lib/libLLVMOrcJIT.a(Speculation.cpp.o): in function `llvm::orc::Speculator::launchCompile(unsigned lon
g)':                                                                                                                                                                          
Speculation.cpp:(.text._ZN4llvm3orc10Speculator13launchCompileEm[_ZN4llvm3orc10Speculator13launchCompileEm]+0x164): undefined reference to `__aarch64_ldadd8_acq_rel'         
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc10Speculator13launchCompileEm[_ZN4llvm3orc10Speculator13launchCompileEm]+
0x200): undefined reference to `__aarch64_ldadd8_acq_rel'                                                                                                                     
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc10Speculator13launchCompileEm[_ZN4llvm3orc10Speculator13launchCompileEm]+
0x2d8): undefined reference to `__aarch64_ldadd8_acq_rel'                                                                                                                     
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc10Speculator13launchCompileEm[_ZN4llvm3orc10Speculator13launchCompileEm]+
0x37c): undefined reference to `__aarch64_ldadd8_acq_rel'                                                                                                                     
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: Speculation.cpp:(.text._ZN4llvm3orc10Speculator13launchCompileEm[_ZN4llvm3orc10Speculator13launchCompileEm]+
0x5b8): undefined reference to `__aarch64_ldadd8_acq_rel'                                                                                                                     
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: ../../lib/libLLVMOrcJIT.a(Speculation.cpp.o):Speculation.cpp:(.text._ZN4llvm3orc10Speculator13launchCompileE
m[_ZN4llvm3orc10Speculator13launchCompileEm]+0x680): more undefined references to `__aarch64_ldadd8_acq_rel' follow                                                           
/nix/store/1g5g7vzlcprmg1d6864fs5r4nf1h5b5j-binutils-2.39/bin/ld: ../../lib/libLLVMOrcJIT.a(ExecutorProcessControl.cpp.o): in function `void llvm::detail::UniqueFunctionBase<
void, llvm::orc::shared::WrapperFunctionResult>::CallImpl<llvm::orc::SelfExecutorProcessControl::jitDispatchViaWrapperFunctionManager(void*, void const*, char const*, unsigne
d long)::{lambda(llvm::orc::shared::WrapperFunctionResult)#1}>(void*, llvm::orc::shared::WrapperFunctionResult&)':                                                            
ExecutorProcessControl.cpp:(.text._ZN4llvm6detail18UniqueFunctionBaseIvJNS_3orc6shared21WrapperFunctionResultEEE8CallImplIZNS2_26SelfExecutorProcessControl36jitDispatchViaWra
pperFunctionManagerEPvPKvPKcmEUlS4_E_EEvS8_RS4_+0x110): undefined reference to `__aarch64_swp4_rel'
````
