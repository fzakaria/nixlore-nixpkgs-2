From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.3.1 -> 20.4.0
Date: Tue, 18 Jul 2023 18:31:32 +0000
Message-ID: <241852.c1640743036@nixpkgs.nixlore.dev>
In-Reply-To: <241852@nixpkgs.nixlore.dev>
References: <241852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241852#issuecomment-1640743036
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It built locally for me using clang 11. I checked the log on Hydra, and it is crashing in a different place (the other logs show clang in the stack trace instead of llvm-ar). The error in Hydra suggests the builder might be low on disk space. The local build of nodejs v20.4.0 required ~30 GiB.
```
LLVM ERROR: IO failure on output stream: No space left on device
PLEASE submit a bug report to https://bugs.llvm.org/ and include the crash backtrace.
Stack dump:
0.      Program arguments: ar -cqs /nix/store/lpj5dy4ji58zxnbn781j0c40xn17kq20-nodejs-20.4.0-libv8/lib/libv8.a @files 
0  libLLVM.dylib            0x000000010b8043d6 llvm::sys::PrintStackTrace(llvm::raw_ostream&) + 54
1  libLLVM.dylib            0x000000010b8031b8 llvm::sys::RunSignalHandlers() + 248
2  libLLVM.dylib            0x000000010b804c70 SignalHandler(int) + 352
3  libsystem_platform.dylib 0x00007ff81b469c1d _sigtramp + 29
4  libcorecrypto.dylib      0x00007ff81b1fc8f6 drbg_update + 215
5  libsystem_c.dylib        0x00007ff81b388ca5 abort + 123
6  libLLVM.dylib            0x000000010b73908e llvm::report_fatal_error(llvm::Twine const&, bool) + 446
7  libLLVM.dylib            0x000000010b7390ab llvm::report_fatal_error(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, bool) + 27
8  libLLVM.dylib            0x000000010b7e5c73 llvm::raw_fd_ostream::~raw_fd_ostream() + 227
9  libLLVM.dylib            0x000000010cbd2a83 llvm::writeArchive(llvm::StringRef, llvm::ArrayRef<llvm::NewArchiveMember>, bool, llvm::object::Archive::Kind, bool, bool, std::__1::unique_ptr<llvm::MemoryBuffer, std::__1::default_delete<llvm::MemoryBuffer> >) + 10963
10 llvm-ar                  0x000000010641f984 performWriteOperation(ArchiveOperation, llvm::object::Archive*, std::__1::unique_ptr<llvm::MemoryBuffer, std::__1::default_delete<llvm::MemoryBuffer> >, std::__1::vector<llvm::NewArchiveMember, std::__1::allocator<llvm::NewArchiveMember> >*) + 3988
11 llvm-ar                  0x000000010641c735 performOperation(ArchiveOperation, llvm::object::Archive*, std::__1::unique_ptr<llvm::MemoryBuffer, std::__1::default_delete<llvm::MemoryBuffer> >, std::__1::vector<llvm::NewArchiveMember, std::__1::allocator<llvm::NewArchiveMember> >*) + 85
12 llvm-ar                  0x000000010641c3a6 performOperation(ArchiveOperation, std::__1::vector<llvm::NewArchiveMember, std::__1::allocator<llvm::NewArchiveMember> >*) + 1110
13 llvm-ar                  0x000000010641b8d7 main + 4343
14 dyld                     0x00007ff81b10e310 start + 2432
/nix/store/6lqprgm9a071m7kjb8fllcilbn4wgrcf-stdenv-darwin/setup: line 164: 88837 Abort trap: 6           ar -cqs $libv8/lib/libv8.a @files
/nix/store/6lqprgm9a071m7kjb8fllcilbn4wgrcf-stdenv-darwin/setup: line 155: pop_var_context: head of shell_variables not a function context
```
