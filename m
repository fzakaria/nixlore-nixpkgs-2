From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: match binutils targetPrefix definition
Date: Sun, 09 Jul 2023 01:40:33 +0000
Message-ID: <242316.c1627567750@nixpkgs.nixlore.dev>
In-Reply-To: <242316@nixpkgs.nixlore.dev>
References: <242316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242316#issuecomment-1627567750
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixStatic is failing to build for me.

At first I noticed the following:
```
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
find: 'install_name_tool': No such file or directory
```
The `fixLibsystemRefs` hook doesn’t take `targetPrefix` into account, which causes it to fail when sandboxing is enabled and the system `install_name_tool` is not available. I’ll be opening a PR to fix that issue. Edit: Opened #242399.

The other issue is it fails during `installCheckPhase`, but it’s not really clear why. There are crash reports in Console.app with the following backtrace for `nix-store`. Interestingly, it does not crash if I run the build manually via `nix develop <failing .drv>`.
```
Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   ???                           	       0x1017fdb94 std::__1::basic_ostream<char, std::__1::char_traits<char>>::sentry::sentry(std::__1::basic_ostream<char, std::__1::char_traits<char>>&) + 28
1   ???                           	       0x100c5cedc std::__1::basic_ostream<char, std::__1::char_traits<char>>& std::__1::__put_character_sequence<char, std::__1::char_traits<char>>(std::__1::basic_ostream<char, std::__1::char_traits<char>>&, char const*, unsigned long) + 68
2   ???                           	       0x100f7d730 nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4::operator()() const + 164
3   ???                           	       0x100f7d68c decltype(std::__1::forward<nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4&>(fp)()) std::__1::__invoke<nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4&>(nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4&) + 12
4   ???                           	       0x100f7d680 void std::__1::__invoke_void_return_wrapper<void>::__call<nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4&>(nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4&) + 12
5   ???                           	       0x100f7d674 std::__1::__function::__alloc_func<nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4, std::__1::allocator<nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4>, void ()>::operator()() + 12
6   ???                           	       0x100f7d5f0 std::__1::__function::__func<nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4, std::__1::allocator<nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&)::$_4>, void ()>::operator()() + 16
7   ???                           	       0x100f75c1c nix::doFork(bool, std::__1::function<void ()>) + 44
8   ???                           	       0x100f757bc nix::startProcess(std::__1::function<void ()>, nix::ProcessOptions const&) + 92
9   ???                           	       0x100f764c0 nix::runProgram2(nix::RunOptions const&) + 436
10  ???                           	       0x100f76268 nix::runProgram(nix::RunOptions&&) + 72
11  ???                           	       0x10143877c nix::Settings::getDefaultExtraPlatforms() + 340
12  ???                           	       0x101433434 nix::Settings::Settings() + 14832
13  ???                           	       0x1014cc740 _GLOBAL__sub_I_globals.cc + 28
14  dyld                          	       0x1a95041e0 invocation function for block in dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const::$_0::operator()() const + 168
15  dyld                          	       0x1a9545c60 invocation function for block in dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 172
16  dyld                          	       0x1a95391a4 invocation function for block in dyld3::MachOFile::forEachSection(void (dyld3::MachOFile::SectionInfo const&, bool, bool&) block_pointer) const + 528
17  dyld                          	       0x1a94e42d8 dyld3::MachOFile::forEachLoadCommand(Diagnostics&, void (load_command const*, bool&) block_pointer) const + 296
18  dyld                          	       0x1a95381cc dyld3::MachOFile::forEachSection(void (dyld3::MachOFile::SectionInfo const&, bool, bool&) block_pointer) const + 192
19  dyld                          	       0x1a953acfc dyld3::MachOFile::forEachInitializerPointerSection(Diagnostics&, void (unsigned int, unsigned int, bool&) block_pointer) const + 160
20  dyld                          	       0x1a9545904 dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 432
21  dyld                          	       0x1a9500864 dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 448
22  dyld                          	       0x1a9500c18 dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&) const + 220
23  dyld                          	       0x1a950426c dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const::$_1::operator()() const + 112
24  dyld                          	       0x1a9500d98 dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const + 304
25  dyld                          	       0x1a9524984 dyld4::APIs::runAllInitializersForMain() + 468
26  dyld                          	       0x1a94e92d0 dyld4::prepare(dyld4::APIs&, dyld3::MachOAnalyzer const*) + 3480
27  dyld                          	       0x1a94e7e18 start + 1964
```
