From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 29 Oct 2023 15:40:41 +0000
Message-ID: <231951.c1784147385@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1784147385
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And… it's clear that even with this patch, this is insufficient. Everything else is unfinished, it explodes at compiler-rt:
```
compiler-rt> 0.      Program arguments: /nix/store/rlj9myaxvlmdl201dp9zq41r5r0dcch6-clang-16.0.6/bin/clang @/build/cc-params.uJFAza
compiler-rt> 1.      <eof> parser at end of file
compiler-rt> 2.      Code generation
compiler-rt>  #0 0x00007fffec6c150e llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x10c150e)
compiler-rt>  #1 0x00007fffec6bf2ac llvm::sys::CleanupOnSignal(unsigned long) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x10bf2ac)
compiler-rt>  #2 0x00007fffec5b21d8 CrashRecoverySignalHandler(int) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0xfb21d8)
compiler-rt>  #3 0x00007fffeb055a70 __restore_rt (/nix/store/lklj3l54p2nr3skprhhkypdfkfkg4pai-glibc-2.38-27/lib/libc.so.6+0x3da70)
compiler-rt>  #4 0x00007fffee3f140f (anonymous namespace)::WinCOFFObjectWriter::GetOrCreateCOFFSymbol(llvm::MCSymbol const*) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x2df140f)
compiler-rt>  #5 0x00007fffee3f28d2 (anonymous namespace)::WinCOFFObjectWriter::executePostLayoutBinding(llvm::MCAssembler&, llvm::MCAsmLayout const&) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x2df28d2)
compiler-rt>  #6 0x00007fffee36600a llvm::MCAssembler::layout(llvm::MCAsmLayout&) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x2d6600a)
compiler-rt>  #7 0x00007fffee366348 llvm::MCAssembler::Finish() (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x2d66348)
compiler-rt>  #8 0x00007fffed1e0e99 llvm::AsmPrinter::doFinalization(llvm::Module&) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x1be0e99)
compiler-rt>  #9 0x00007fffec836a1c llvm::FPPassManager::doFinalization(llvm::Module&) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x1236a1c)
compiler-rt> #10 0x00007fffec841448 llvm::legacy::PassManagerImpl::run(llvm::Module&) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0x1241448)
compiler-rt> #11 0x00007ffff5d63c47 clang::EmitBackendOutput(clang::DiagnosticsEngine&, clang::HeaderSearchOptions const&, clang::CodeGenOptions const&, clang::TargetOptions const&, clang::LangOptions const&, llvm::StringRef, llvm::Module*, clang::BackendAction, std::unique_ptr<llvm::raw_pwrite_stream, std::default_delete<llvm::raw_pwrite_stream>>) (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x1d63c47)
compiler-rt> #12 0x00007ffff61a067e clang::BackendConsumer::HandleTranslationUnit(clang::ASTContext&) (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x21a067e)
compiler-rt> #13 0x00007ffff4bc7641 clang::ParseAST(clang::Sema&, bool, bool) (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0xbc7641)
compiler-rt> #14 0x00007ffff6ad1009 clang::FrontendAction::Execute() (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x2ad1009)
compiler-rt> #15 0x00007ffff6a568e9 clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x2a568e9)
compiler-rt> #16 0x00007ffff6b5841b clang::ExecuteCompilerInvocation(clang::CompilerInstance*) (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x2b5841b)
compiler-rt> #17 0x000000000041852d cc1_main(llvm::ArrayRef<char const*>, char const*, void*) (/nix/store/rlj9myaxvlmdl201dp9zq41r5r0dcch6-clang-16.0.6/bin/clang+0x41852d)
compiler-rt> #18 0x0000000000413b77 ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>&) (/nix/store/rlj9myaxvlmdl201dp9zq41r5r0dcch6-clang-16.0.6/bin/clang+0x413b77)
compiler-rt> #19 0x00007ffff66d5275 void llvm::function_ref<void ()>::callback_fn<clang::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>>*, bool*) const::'lambda'()>(long) (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x26d5275)
compiler-rt> #20 0x00007fffec5b25e3 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) (/nix/store/awvrzchmgvlpsdiz8z4b2yhcilppww2n-llvm-16.0.6-lib/lib/libLLVM-16.so+0xfb25e3)
compiler-rt> #21 0x00007ffff66d5621 clang::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>>*, bool*) const (.part.0) (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x26d5621)
compiler-rt> #22 0x00007ffff66a09d4 clang::driver::Compilation::ExecuteCommand(clang::driver::Command const&, clang::driver::Command const*&, bool) const (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x26a09d4)
compiler-rt> #23 0x00007ffff66a14bd clang::driver::Compilation::ExecuteJobs(clang::driver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::Command const*>>&, bool) const (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x26a14bd)
compiler-rt> #24 0x00007ffff66b2f4c clang::driver::Driver::ExecuteCompilation(clang::driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::Command const*>>&) (/nix/store/g69z2zcyam9kx621bh6cyd3ahbiii6sw-clang-16.0.6-lib/lib/libclang-cpp.so.16+0x26b2f4c)
compiler-rt> #25 0x0000000000416694 clang_main(int, char**) (/nix/store/rlj9myaxvlmdl201dp9zq41r5r0dcch6-clang-16.0.6/bin/clang+0x416694)
compiler-rt> #26 0x00007fffeb03ffce __libc_start_call_main (/nix/store/lklj3l54p2nr3skprhhkypdfkfkg4pai-glibc-2.38-27/lib/libc.so.6+0x27fce)
compiler-rt> #27 0x00007fffeb040089 __libc_start_main@GLIBC_2.2.5 (/nix/store/lklj3l54p2nr3skprhhkypdfkfkg4pai-glibc-2.38-27/lib/libc.so.6+0x28089)
compiler-rt> #28 0x000000000040f615 _start (/nix/store/rlj9myaxvlmdl201dp9zq41r5r0dcch6-clang-16.0.6/bin/clang+0x40f615)
compiler-rt> clang-16: error: clang frontend command failed with exit code 139 (use -v to see invocation)
compiler-rt> clang version 16.0.6
compiler-rt> Target: x86_64-unknown-uefi
compiler-rt> Thread model: posix
compiler-rt> InstalledDir: /nix/store/rlj9myaxvlmdl201dp9zq41r5r0dcch6-clang-16.0.6/bin
compiler-rt> clang-16: note: diagnostic msg: 
compiler-rt> ********************
compiler-rt> 
compiler-rt> PLEASE ATTACH THE FOLLOWING FILES TO THE BUG REPORT:
compiler-rt> Preprocessed source(s) and associated run script(s) are located at:
compiler-rt> clang-16: note: diagnostic msg: /build/apple_versioning-b1b33f.c
compiler-rt> clang-16: note: diagnostic msg: /build/apple_versioning-b1b33f.sh
compiler-rt> clang-16: note: diagnostic msg:
```
aarch64 is not supported, etc, etc.
