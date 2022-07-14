From: "Itaros" <Itaros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv
Date: Thu, 14 Jul 2022 14:54:25 +0000
Message-ID: <181485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181485
X-GitHub-Login: Itaros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This change ensures that libc++abi is linked on all platforms explicitly by cc-wrapper if stdenv is LLVM.

This is designed to address https://github.com/NixOS/nixpkgs/issues/166205

Rationale:

Currently, attempt to build c++ software which requires abi-realted features like exceptions using LLVM >=12 breaks link phase.

For example, boost build(fails):
> nix-build -E "with import <nixpkgs>{}; pkgs.boost-build.override {stdenv = pkgs.llvmPackages_14.stdenv;}"
```
> clang++ -x c++ -std=c++11 -O3 -s -DNDEBUG builtins.cpp class.cpp command.cpp compile.cpp constants.cpp cwd.cpp debug.cpp debugger.cpp execcmd.cpp execnt.cpp execunix.cpp filesys.cpp filent.cpp fileunix.cpp frames.cpp function.cpp glob.cpp hash.cpp hcache.cpp hdrmacro.cpp headers.cpp jam_strings.cpp jam.cpp jamgram.cpp lists.cpp make.cpp make1.cpp md5.cpp mem.cpp modules.cpp native.cpp object.cpp option.cpp output.cpp parse.cpp pathnt.cpp pathsys.cpp pathunix.cpp regexp.cpp rules.cpp scan.cpp search.cpp startup.cpp subst.cpp sysinfo.cpp timestamp.cpp variable.cpp w32_getreg.cpp modules/order.cpp modules/path.cpp modules/property-set.cpp modules/regex.cpp modules/sequence.cpp modules/set.cpp -o b2
ld: warning: option -s is obsolete and being ignored
Undefined symbols for architecture arm64:
  "operator delete(void*)", referenced from:
      builtin_normalize_path(frame*, int) in builtins-da63fb.o
      var_parse_group_compile(VAR_PARSE_GROUP const*, compiler*) in function-7967a9.o
      var_parse_to_string(VAR_PARSE_VAR const*, bool) in function-7967a9.o
      var_parse_to_string(VAR_PARSE_GROUP*, bool) in function-7967a9.o
      b2::paths::normalize(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) in pathsys-eb8532.o
      b2::startup::builtin_boost_build(frame*, int) in startup-0cdd77.o
      b2::startup::bootstrap(frame*) in startup-0cdd77.o
      ...
  "operator new(unsigned long)", referenced from:
      var_parse_to_string(VAR_PARSE_VAR const*, bool) in function-7967a9.o
      b2::startup::builtin_boost_build(frame*, int) in startup-0cdd77.o
      b2::startup::bootstrap(frame*) in startup-0cdd77.o
      std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > std::__1::operator+<char, std::__1::char_traits<char>, std::__1::allocator<char> >(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) in startup-0cdd77.o
  "___cxa_allocate_exception", referenced from:
      std::__1::__throw_length_error(char const*) in function-7967a9.o
      std::__1::__throw_length_error(char const*) in startup-0cdd77.o
  "___cxa_begin_catch", referenced from:
      ___clang_call_terminate in startup-0cdd77.o
  "___cxa_free_exception", referenced from:
      std::__1::__throw_length_error(char const*) in function-7967a9.o
      std::__1::__throw_length_error(char const*) in startup-0cdd77.o
  "___cxa_throw", referenced from:
      std::__1::__throw_length_error(char const*) in function-7967a9.o
      std::__1::__throw_length_error(char const*) in startup-0cdd77.o
  "___gxx_personality_v0", referenced from:
      builtin_normalize_path(frame*, int) in builtins-da63fb.o
      var_parse_group_compile(VAR_PARSE_GROUP const*, compiler*) in function-7967a9.o
      var_parse_to_string(VAR_PARSE_VAR const*, bool) in function-7967a9.o
      var_parse_to_string(VAR_PARSE_GROUP*, bool) in function-7967a9.o
      std::__1::__throw_length_error(char const*) in function-7967a9.o
      b2::paths::normalize(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) in pathsys-eb8532.o
      b2::startup::builtin_boost_build(frame*, int) in startup-0cdd77.o
      ...
ld: symbol(s) not found for architecture arm64
clang-14: error: linker command failed with exit code 1 (use -v to see invocation)
```
For example, cmake(succeeds):
> nix-build -E "with import <nixpkgs>{}; pkgs.cmake.override {stdenv = pkgs.llvmPackages_14.stdenv;}"

There is an attempt to introduce the same change as in https://github.com/NixOS/nixpkgs/pull/181143 which has proposed commit as focused on fixing zig instead of enforcing libc++abi link as a separate concern.

In conclusion: why enforcing libc++abi link?

- This is what is already done for linux.
- There is no point in doing it differently and adding isDarwin duct tape to every libc++ ABI-consuming package considering the actual reason behind the requirement. See following point:
- There is a discussion which I find interesting related to static linking shenanigans( https://reviews.llvm.org/D96070 ) which provides quite a few insights: Apple stock system libc++ is indeed already contains libc++abi inside which is reasonable considering this system is strictly single ABI, while LLVM libc++ does and will continue to require explicit ABI specification at link time because there are a few different ABIs available(which opens a huge can of worms related to cc-wrapper - it is quite unhealthy to do linking spec in there in a such blunt way. The proper way would be to expose ability to specify libc++ ABI for LLVM stdenvs and link accordingly(both for Linux and Darwin), but for now this is quite okay, I think).
- Usage of reexport seems to be  obsolete legacy or at least of libc++ internals support, but I can't find strong evidence about it as associated changes are quite contradictory(see linked nixpkgs issue for examples)

Some random test runs after the change:

> nix-build -E "with import ./.{}; pkgs.boost-build.override {stdenv = pkgs.llvmPackages_14.stdenv;}"
> otool -L result/bin/b2
```
result/bin/b2:
        /nix/store/j146zdsqp37rlidxarnj5zigh6ilqvrs-libcxxabi-14.0.6/lib/libc++abi.1.dylib (compatibility version 1.0.0, current version 1.0.0)
        /nix/store/jwk3wdc1fwbw7qvd2jjsgcnlwwy99z5d-libcxx-14.0.6/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```
> nix-build -E "with import ./.{}; pkgs.boost-build.override {stdenv = pkgs.llvmPackages_11.stdenv;}"
> otool -L result/bin/b2
```
result/bin/b2:
        /nix/store/vszv8b85jk3f5ad6bi2y4jcmrvrb6qjh-libcxxabi-11.1.0/lib/libc++abi.1.dylib (compatibility version 1.0.0, current version 1.0.0)
        /nix/store/a6hrx5qnk5sfjc45y3dzskdjb6y049nd-libcxx-11.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```
> nix-build -E "with import ./.{}; pkgs.boost-build"
> otool -L result/bin/b2
```
result/bin/b2:
        /nix/store/vszv8b85jk3f5ad6bi2y4jcmrvrb6qjh-libcxxabi-11.1.0/lib/libc++abi.1.dylib (compatibility version 1.0.0, current version 1.0.0)
        /nix/store/a6hrx5qnk5sfjc45y3dzskdjb6y049nd-libcxx-11.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```
> nix-build --system x86_64-darwin -E "with import ./.{}; pkgs.boost-build.override {stdenv = pkgs.llvmPackages_14.stdenv;}"
> otool -L result/bin/b2
```
result/bin/b2:
        /nix/store/h02cjzyvvcwggdha3nlzj3drlb7a3jp4-libcxxabi-14.0.6/lib/libc++abi.1.dylib (compatibility version 1.0.0, current version 1.0.0)
        /nix/store/fah6lawx65gr3dwkhzkd097igfq070qa-libcxx-14.0.6/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181485
base-commit: 5b00bdffa2be77f8bbf09285c7aafceb5cd31e72
