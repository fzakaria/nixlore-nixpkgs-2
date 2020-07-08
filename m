From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create an environment with clang, libc++ with support of clangd
Date: Wed, 08 Jul 2020 18:38:47 +0000
Message-ID: <92739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92739
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Not really a bug but I'm struggling setting up an environment with clang, libc++ and the support of clangd as a linter in vim.
I wonder if anyone already managed to set up this kind of environment.

**To Reproduce**

Here are the minimum files I created to try to setup the whole thing:

The `shell.nix`:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;
let
  vim = pkgs.vim_configurable.customize {
    name = "vim";
    vimrcConfig = {
      customRC = ''
        let g:ale_linters = {
          \ 'cpp': ['clangd'],
          \ }
        let g:ale_fixers = {
          \ 'cpp': ['clang-format'],
          \ }

        set omnifunc=ale#completion#OmniFunc
        let g:ale_completion_enabled = 1

        let g:ale_c_parse_compile_commands = 1
        let g:ale_c_build_dir = 'build'
        let g:ale_c_clangformat_options = '-style=file'
        let g:ale_cpp_clangd_options = '-compile-commands-dir=build'
        let g:ale_fix_on_save = 1
      '';

      packages = {
        core = {
          start = with pkgs.vimPlugins; [ale];
        };
      };
    };
  };
in
pkgs.llvmPackages_9.libcxxStdenv.mkDerivation {
  name = "env-clang-libc++";
  buildInputs = [cmake ninja vim];
  shellHooks = ''
    mkdir -p build
    export SRC_DIR="$PWD"
    export BUILD_DIR="$(realpath build)"
    alias cm='pushd "$BUILD_DIR" && cmake -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON "$SRC_DIR" && popd'
    cm
  '';
}
```
... a `main.cpp`:
```cpp
#include <cstdlib>
#include <iostream>

int main() {
  std::cout << "hello world" << std::endl;
  return EXIT_SUCCESS;
}
```
... a minimal `CMakeLists.txt`:
```cmake
cmake_minimum_required(VERSION 3.10)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
project(Main)
add_executable(Main main.cpp)
```
Running `nix-shell` obviously launches the shell and runs `cmake` for `compile_commands.json` to be present in the `build` directory.

Lets build `Main` and check that `libc++` is linked:
```bash
~/projects/llvmenv  λ. nix-shell 
~/projects/llvmenv/build ~/projects/llvmenv
-- The C compiler identification is Clang 9.0.1
-- The CXX compiler identification is Clang 9.0.1
-- Check for working C compiler: /nix/store/7cz8fmvmp94bxbd57p7wm22qw1q0qq9h-clang-wrapper-9.0.1/bin/clang
-- Check for working C compiler: /nix/store/7cz8fmvmp94bxbd57p7wm22qw1q0qq9h-clang-wrapper-9.0.1/bin/clang -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/7cz8fmvmp94bxbd57p7wm22qw1q0qq9h-clang-wrapper-9.0.1/bin/clang++
-- Check for working CXX compiler: /nix/store/7cz8fmvmp94bxbd57p7wm22qw1q0qq9h-clang-wrapper-9.0.1/bin/clang++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done
-- Generating done
-- Build files have been written to: /home/identity/projects/llvmenv/build
~/projects/llvmenv
[nix-shell] ~/projects/llvmenv  λ. cd build && ninja
[2/2] Linking CXX executable Main
[nix-shell] ~/projects/llvmenv/build  λ. readelf -d Main && cd ..

Dynamic section at offset 0x2cf0 contains 32 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libc++abi.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc++.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/rr1hdv6cvb8bd86x3qf1na88ml15rr45-env-clang-libc++/lib64:/nix/store/rr1hdv6cvb8bd86x3qf1na88ml15rr45-env-clang-libc++/lib:/nix/store/i8cgz3in0v41kzays4mwn1mv5xrrsjb1-libc++-9.0.1/lib:/nix/store/4xnjwan2nnnkc2wsqvpdbfq86wdgqifs-libc++abi-9.0.1/lib:/nix/store/9hy6c2hv8lcwc6clnc1p2jf09cs5q9dp-glibc-2.30/lib]
```
So the build environment is correctly set up.
But there's something wrong with `clangd`. It should lint when running `vim main.cpp` but whatever I write into the file it gets correctly formatted thanks to `clang-format` but not linted at all.
Running the command `:ALEInfo` in the editor tells me `clangd` has been found but nothing else :man_shrugging: .

Anybody managed to have a working `clangd` in this kind of environment?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92739
