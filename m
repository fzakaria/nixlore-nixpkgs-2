From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Thu, 08 Jun 2023 16:47:55 +0000
Message-ID: <236675.c1583018195@nixpkgs.nixlore.dev>
In-Reply-To: <236675@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#issuecomment-1583018195
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixd>  0# nixd::sigHandler(int) in nixd
nixd>  1# 0x00007FFFEF005D30 in /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6
nixd>  2# __pthread_kill_implementation in /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6
nixd>  3# __GI_raise in /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6
nixd>  4# abort in /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6
nixd>  5# __gnu_cxx::__verbose_terminate_handler() [clone .cold] in /nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib/libstdc++.so.6
nixd>  6# __cxxabiv1::__terminate(void (*)()) in /nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib/libstdc++.so.6
nixd>  7# 0x00007FFFEF288FF5 in /nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib/libstdc++.so.6
nixd>  8# 0x00007FFFEF289247 in /nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib/libstdc++.so.6
nixd>  9# nix::createSymlink(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::optional<long>) [clone .cold] in /nix/store/rbm1pzh07byv9s9fr99c2pqmw743jn9s-nix-2.16.1/lib/libnixutil.so
nixd> 10# nix::LocalStore::LocalStore(std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > > const&) in /nix/store/rbm1pzh07byv9s9fr99c2pqmw743jn9s-nix-2.16.1/lib/libnixstore.so
nixd> 11# nix::openFromNonUri(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > > const&) in /nix/store/rbm1pzh07byv9s9fr99c2pqmw743jn9s-nix-2.16.1/lib/libnixstore.so
nixd> 12# nix::openStore(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > > const&) [clone .cold] in /nix/store/rbm1pzh07byv9s9fr99c2pqmw743jn9s-nix-2.16.1/lib/libnixstore.so
nixd> 13# nix::StoreCommand::createStore() in /nix/store/rbm1pzh07byv9s9fr99c2pqmw743jn9s-nix-2.16.1/lib/libnixcmd.so
nixd> 14# nix::StoreCommand::getStore() in /nix/store/rbm1pzh07byv9s9fr99c2pqmw743jn9s-nix-2.16.1/lib/libnixcmd.so
nixd> 15# nix::EvalCommand::getEvalState() in /nix/store/rbm1pzh07byv9s9fr99c2pqmw743jn9s-nix-2.16.1/lib/libnixcmd.so
nixd> 16# nixd::Server::evalInstallable(llvm::StringRef, int) in /build/source/build/lib/nixd/libnixd-lsp.so
nixd> 17# void llvm::detail::UniqueFunctionBase<void>::CallImpl<nixd::Server::updateWorkspaceVersion(llvm::StringRef)::{lambda()#1}>(void*) in /build/source/build/lib/nixd/libnixd-lsp.so
nixd> 18# nixd::Server::forkWorker(llvm::unique_function<void ()>, std::deque<std::unique_ptr<nixd::Server::Proc, std::default_delete<nixd::Server::Proc> >, std::allocator<std::unique_ptr<nixd::Server::Proc, std::default_delete<nixd::Server::Proc> > > >&) in /build/source/build/lib/nixd/libnixd-lsp.so
nixd> 19# nixd::Server::updateWorkspaceVersion(llvm::StringRef) in /build/source/build/lib/nixd/libnixd-lsp.so
nixd> 20# nixd::Server::addDocument(llvm::StringRef, llvm::StringRef, llvm::StringRef) in /build/source/build/lib/nixd/libnixd-lsp.so
nixd> 21# nixd::Server::onDocumentDidOpen(lspserver::DidOpenTextDocumentParams const&) in /build/source/build/lib/nixd/libnixd-lsp.so
nixd> 22# void llvm::detail::UniqueFunctionBase<void, llvm::json::Value>::CallImpl<lspserver::HandlerRegistry::addNotification<lspserver::DidOpenTextDocumentParams, nixd::Server>(llvm::StringLiteral, nixd::Server*, void (nixd::Server::*)(lspserver::DidOpenTextDocumentParams const&))::{lambda(llvm::json::Value)#1}>(void*, llvm::json::Value&) in /build/source/build/lib/nixd/libnixd-lsp.so
nixd> 23# lspserver::LSPServer::onNotify(llvm::StringRef, llvm::json::Value) in /build/source/build/lib/lspserver/libnixd-lspserver.so
nixd> 24# lspserver::InboundPort::dispatch(llvm::json::Value, lspserver::MessageHandler&) in /build/source/build/lib/lspserver/libnixd-lspserver.so
nixd> 25# lspserver::InboundPort::loop(lspserver::MessageHandler&) in /build/source/build/lib/lspserver/libnixd-lspserver.so
nixd> 26# main in nixd
nixd> 27# __libc_start_call_main in /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6
nixd> 28# __libc_start_main_alias_2 in /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6
nixd> 29# _start in nixd
```
And looks like our regression tests will randomly fail inside nix sandbox, (filesystem access?). (See the stacktrace)
