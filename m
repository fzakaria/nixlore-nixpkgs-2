From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Sun, 09 Apr 2023 05:12:41 +0000
Message-ID: <206495.c1501043411@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1501043411
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newest build dies with same backtrace...  Since it says radeon (lines 13-19), makes me wonder what gpus @zhaofengli and @norpol are running?   AMD (me) / Nvidia / Intel?

```sh
export REV=e2f3ffe9d593412fd48bbf4ed382e4b5f219a523
time nix --extra-experimental-features flakes profile install --impure github:zhaofengli/nixpkgs/${REV}#bambu-studio
echo "bt" | coredumpctl debug # dump backtrace of last core
```

```cpp
(gdb) bt
#0  0x00007f2a78693b40 in llvm::MachinePointerInfo::getAddrSpace() const () from /nix/store/1a31x70as21dm8dbl25h1qqvy5if4qsi-llvm-15.0.7-lib/lib/libLLVM-15.so
#1  0x00007f2a78bc0a0a in AddNodeIDCustom(llvm::FoldingSetNodeID&, llvm::SDNode const*) () from /nix/store/1a31x70as21dm8dbl25h1qqvy5if4qsi-llvm-15.0.7-lib/lib/libLLVM-15.so
#2  0x00007f28e99c0a7d in llvm::FoldingSetBase::GetOrInsertNode(llvm::FoldingSetBase::Node*, llvm::FoldingSetBase::FoldingSetInfo const&) ()
   from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#3  0x00007f28ea4316e3 in llvm::SelectionDAG::AddModifiedNodeToCSEMaps(llvm::SDNode*) () from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#4  0x00007f28ea4314e0 in llvm::SelectionDAG::ReplaceAllUsesWith(llvm::SDNode*, llvm::SDNode*) () from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#5  0x00007f28ea2b0c78 in llvm::SelectionDAG::Combine(llvm::CombineLevel, llvm::AAResults*, llvm::CodeGenOpt::Level) ()
   from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#6  0x00007f28ea464b58 in llvm::SelectionDAGISel::CodeGenAndEmitDAG() () from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#7  0x00007f28ea4677fc in llvm::SelectionDAGISel::SelectAllBasicBlocks(llvm::Function const&) () from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#8  0x00007f28ea46a012 in llvm::SelectionDAGISel::runOnMachineFunction(llvm::MachineFunction&) [clone .part.0] ()
   from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#9  0x00007f28e9ef2d97 in llvm::MachineFunctionPass::runOnFunction(llvm::Function&) () from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#10 0x00007f28e9c1fc30 in llvm::FPPassManager::runOnFunction(llvm::Function&) () from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#11 0x00007f28eb267eca in (anonymous namespace)::CGPassManager::runOnModule(llvm::Module&) () from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#12 0x00007f28e9c21634 in llvm::legacy::PassManagerImpl::run(llvm::Module&) () from /nix/store/np4sh6in90c2yjm5znfr1qcaznlmyj7l-llvm-14.0.6-lib/lib/libLLVM-14.so
#13 0x00007f2a022e2206 in ac_compile_module_to_elf () from /run/opengl-driver/lib/dri/radeonsi_dri.so
#14 0x00007f2a022336e1 in si_compile_llvm () from /run/opengl-driver/lib/dri/radeonsi_dri.so
#15 0x00007f2a02235e9c in si_llvm_compile_shader () from /run/opengl-driver/lib/dri/radeonsi_dri.so
#16 0x00007f2a0223024e in si_compile_shader () from /run/opengl-driver/lib/dri/radeonsi_dri.so
#17 0x00007f2a02256e1d in si_init_shader_selector_async(void*, void*, int) () from /run/opengl-driver/lib/dri/radeonsi_dri.so
#18 0x00007f2a01ab7099 in util_queue_thread_func () from /run/opengl-driver/lib/dri/radeonsi_dri.so
#19 0x00007f2a01b020c7 in impl_thrd_routine () from /run/opengl-driver/lib/dri/radeonsi_dri.so
#20 0x00007f2a83888e86 in start_thread () from /nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib/libc.so.6
#21 0x00007f2a8390fd30 in clone3 () from /nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib/libc.so.6
(gdb) 
```
