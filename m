From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Tue, 14 Feb 2023 05:33:04 +0000
Message-ID: <214524.c1429146432@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1429146432
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay in getting to this.

Minimizing your example ultimately leaves me with:
```bash
/nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld \
    -L/nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib \
    '-lc++'
```
Staring at the output of ^ with `--verbose` reveals that `libc++.so` is a linker script that appears to be passing in `-l`:
```
GNU ld (GNU Binutils) 2.39
  Supported emulations:
   elf_x86_64
   elf32_x86_64
   elf_i386
   elf_iamcu
using internal linker script:
<snipped>
/nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld: mode elf_x86_64
attempt to open /nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib/libc++.so succeeded
opened script file /nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib/libc++.so
/nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib/libc++.so
opened script file /nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib/libc++.so
-attempt to open /nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib/libc++.so.1 succeeded
/nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib/libc++.so.1
attempt to open /nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib/l failed
attempt to open l failed
attempt to open /nix/store/a1z9c4pmipjzcimqjzr8hlc3m143acwi-libcxx-15.0.7/lib/l failed
```
For LLVM 14 this file looks like:
```console
$ nix-shell --expr "with (import <nixpkgs> {}); mkShell { libcxx = llvmPackages_14.libcxx; }" --run 'cat $libcxx/lib/libc++.so'
INPUT(libc++.so.1 -lc++abi)
```
But for LLVM 15:
```console
$ nix-shell --expr "with (import <nixpkgs> {}); mkShell { libcxx = llvmPackages_15.libcxx; }" --run 'cat $libcxx/lib/libc++.so'
INPUT(libc++.so.1 -l)
```
EDIT: whoops, my bad; just noticed that you already mentioned this in your post, I totally missed it

----

Looking through the `libcxx` source, this file appears to be generated [here](https://github.com/llvm/llvm-project/blob/b8f8e4530c47754f0384c9a824ae9917a449436c/libcxx/src/CMakeLists.txt#L241-L260); specifically the `-lc++abi` should be coming from [here](https://github.com/llvm/llvm-project/blob/b8f8e4530c47754f0384c9a824ae9917a449436c/libcxx/src/CMakeLists.txt#L245-L247) based on `libcxx-abi-shared`. For Linux/macOS (i.e. platforms using libc++-abi) that should be set [here](https://github.com/llvm/llvm-project/blob/aa656f6c2dec73faceeed21e15401d8f0c743c8b/libcxx/cmake/Modules/HandleLibCXXABI.cmake#L135-L136).

Poking around a bit suggests that this is a bug in upstream; `libcxx-abi-shared` is not an interface library so it has no `IMPORTED_LIBNAME` (though it has an [`IMPORTED_LOCATION`](https://github.com/llvm/llvm-project/blob/aa656f6c2dec73faceeed21e15401d8f0c743c8b/libcxx/cmake/Modules/HandleLibCXXABI.cmake#L79)) and its `OUTPUT_NAME` is never set.

And sure enough, looking at upstream reveals that has been [patched in LLVM16+](https://github.com/llvm/llvm-project/commit/57c7bb3ec89565c68f858d316504668f9d214d59) (see [here](https://reviews.llvm.org/D133566)).
