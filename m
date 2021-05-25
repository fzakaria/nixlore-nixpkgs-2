From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] chromium: 90.0.4430.212 -> 91.0.4472.77
Date: Tue, 25 May 2021 21:02:19 +0000
Message-ID: <124424.c848261753@nixpkgs.nixlore.dev>
In-Reply-To: <124424@nixpkgs.nixlore.dev>
References: <124424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124424#issuecomment-848261753
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clange crashed on me:

  logs
```
PLEASE submit a bug report to https://bugs.llvm.org/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.      Program arguments: /nix/store/bpa1nfsmds1d03g0vmsdjks7zx9jaj19-clang-12.0.0/bin/clang++ -O2 -D_FORTIFY_SOURCE=2 -fstack-protector-strong --param ssp-buffer-size=4 -fno-strict-overflow -Wformat -Wformat-security -Werror=format-security -fPIC -MMD ->
1.      <eof> parser at end of file
2.      Per-module optimization passes
3.      Running pass 'CallGraph Pass Manager' on module '../../third_party/openscreen/src/tools/cddl/parse.cc'.
 #0 0x00007fffeedbf30d llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xdc030d)
 #1 0x00007fffeedbd104 llvm::sys::RunSignalHandlers() (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xdbe104)
 #2 0x00007fffeedbd399 llvm::sys::CleanupOnSignal(unsigned long) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xdbe399)
 #3 0x00007fffeecdf7e8 CrashRecoverySignalHandler(int) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xce07e8)
 #4 0x00007ffff7fbcee0 __restore_rt (/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libpthread.so.0+0x12ee0)
 #5 0x00007fffeef73465 llvm::ValueHandleBase::AddToExistingUseListAfter(llvm::ValueHandleBase*) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xf74465)
 #6 0x00007fffeef736b6 llvm::ValueHandleBase::ValueIsDeleted(llvm::Value*) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xf746b6)
 #7 0x00007fffeef73eb5 llvm::Value::~Value() (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xf74eb5)
 #8 0x00007ffff00db55c llvm::LegacyInlinerBase::removeDeadFunctions(llvm::CallGraph&, bool) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0x20dc55c)
 #9 0x00007ffff03495ac (anonymous namespace)::CGPassManager::runOnModule(llvm::Module&) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0x234a5ac)
#10 0x00007fffeef0e060 llvm::legacy::PassManagerImpl::run(llvm::Module&) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xf0f060)
#11 0x00007ffff603cc4b clang::EmitBackendOutput(clang::DiagnosticsEngine&, clang::HeaderSearchOptions const&, clang::CodeGenOptions const&, clang::TargetOptions const&, clang::LangOptions const&, llvm::DataLayout const&, llvm::Module*, clang::BackendActio>
#12 0x00007ffff63ac169 clang::BackendConsumer::HandleTranslationUnit(clang::ASTContext&) (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.12+0x1e2a169)
#13 0x00007ffff4fcb169 clang::ParseAST(clang::Sema&, bool, bool) (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.12+0xa49169)
#14 0x00007ffff63aade2 clang::CodeGenAction::ExecuteAction() (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.12+0x1e28de2)
#15 0x00007ffff6cf17f1 clang::FrontendAction::Execute() (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.12+0x276f7f1)
#16 0x00007ffff6c8af13 clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.12+0x2708f13)
#17 0x00007ffff6d7a4f0 clang::ExecuteCompilerInvocation(clang::CompilerInstance*) (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.12+0x27f84f0)
#18 0x0000000000415fa1 cc1_main(llvm::ArrayRef<char const*>, char const*, void*) (/nix/store/bpa1nfsmds1d03g0vmsdjks7zx9jaj19-clang-12.0.0/bin/clang+++0x415fa1)
#19 0x00000000004134ab ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>&) (/nix/store/bpa1nfsmds1d03g0vmsdjks7zx9jaj19-clang-12.0.0/bin/clang+++0x4134ab)
#20 0x00007ffff6935d15 void llvm::function_ref<void ()>::callback_fn<clang::driver::CC1Command::Execute(llvm::ArrayRef<llvm::Optional<llvm::StringRef> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, bool*) const::'lamb>
#21 0x00007fffeecdf8e3 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) (/nix/store/f35q50157kiywrx8bchf40r82icmjns7-llvm-12.0.0-lib/lib/libLLVM-12.so+0xce08e3)
#22 0x00007ffff6936816 clang::driver::CC1Command::Execute(llvm::ArrayRef<llvm::Optional<llvm::StringRef> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, bool*) const (.part.0) (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cba>
#23 0x00007ffff6909637 clang::driver::Compilation::ExecuteCommand(clang::driver::Command const&, clang::driver::Command const*&) const (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.12+0x2387637)
#24 0x00007ffff6909fa9 clang::driver::Compilation::ExecuteJobs(clang::driver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::Command const*> >&) const (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.1>
#25 0x00007ffff6917271 clang::driver::Driver::ExecuteCompilation(clang::driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::Command const*> >&) (/nix/store/0rsvvga9xsvghfbdmws5wd276r7cbahl-clang-12.0.0-lib/lib/libclang-cpp.so.12+0x23>
#26 0x000000000041163a main (/nix/store/bpa1nfsmds1d03g0vmsdjks7zx9jaj19-clang-12.0.0/bin/clang+++0x41163a)
#27 0x00007fffedb25cbd __libc_start_main (/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6+0x23cbd)
#28 0x000000000041304a _start (/nix/store/bpa1nfsmds1d03g0vmsdjks7zx9jaj19-clang-12.0.0/bin/clang+++0x41304a)
clang++: error: clang frontend command failed with exit code 139 (use -v to see invocation)
clang version 12.0.0
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/bpa1nfsmds1d03g0vmsdjks7zx9jaj19-clang-12.0.0/bin
clang++: note: diagnostic msg:
********************

PLEASE ATTACH THE FOLLOWING FILES TO THE BUG REPORT:
Preprocessed source(s) and associated run script(s) are located at:
clang++: note: diagnostic msg: ../../tools/clang/crashreports/parse-73f8b0.cpp
clang++: note: diagnostic msg: ../../tools/clang/crashreports/parse-73f8b0.sh
clang++: note: diagnostic msg:
```
