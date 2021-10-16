From: "karnawhat" <karnawhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrapped clang binaries do not generate UUIDs
Date: Sat, 16 Oct 2021 04:47:21 +0000
Message-ID: <141838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141838
X-GitHub-Login: karnawhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When compiling c/cpp code using the wrapped `clang/clang++` binaries within a nix-shell, the final executable does not contain the load command named `LC_UUID`. Having this is necessary to associate the DWARF debug symbols in the `dSYM` bundle with their respective line(s) in the source code, as mentioned in [this writeup](http://wiki.dwarfstd.org/index.php?title=Apple%27s_%22Lazy%22_DWARF_Scheme).

Comparing this to the final executable built using the Apple installed version of `clang`, a proper UUID is generated:
```
# % otool -l main | grep -A 2 LC_UUID
Load command 8
     cmd LC_UUID
 cmdsize 24
    uuid 198BC9BF-DEBF-3D1E-A6D2-FDFF46E4BFEB
```
This suggests that the linker (within the `nix` environment) is either not creating the UUID, or, if it is generating one, not storing it in the load command. Tested with both `llvmPackages_11.clang` and `llvmPackages_12.clang`.

### Steps to Reproduce

1. Create nix shell environment from nixpkgs cache, and activate using `nix-shell`
```nix
# shell.nix
with import <nixpkgs> {};

let
  pprof = buildGoModule rec {
    pname = "pprof";
    version = "unstable-2021-09-30";

    src = fetchFromGitHub {
      owner = "google";
      repo = "pprof";
      rev = "7fe48b4c820be13151ae35ce5a5e3f54f1b53eef";
      sha256 = "05nr3igdigs1586qplwfm17hfw0v81jy745g6vayq7cbplljfjb1";
    };

    vendorSha256 = "0yl8y3m2ia3cwxhmg1km8358a0225khimv6hcvras8r2glm69h3f";

    meta = with lib; {
      description = "A tool for visualization and analysis of profiling data";
      homepage = "https://github.com/google/pprof";
      license = licenses.asl20;
      longDescription = ''
        pprof reads a collection of profiling samples in profile.proto format
        and generates reports to visualize and help analyze the data. It can
        generate both text and graphical reports (through the use of the dot
        visualization package).

        profile.proto is a protocol buffer that describes a set of callstacks
        and symbolization information. A common usage is to represent a set of
        sampled callstacks from statistical profiling. The format is described
        on the proto/profile.proto file. For details on protocol buffers, see
        https://developers.google.com/protocol-buffers

        Profiles can be read from a local file, or over http. Multiple profiles
        of the same type can be aggregated or compared.

        If the profile samples contain machine addresses, pprof can symbolize
        them through the use of the native binutils tools (addr2line and nm).

        This is not an official Google product.
      '';
    };
  };
in mkShell {
  name = "cpp_dev";
  buildInputs = [
    # cpu/memory profiling
    pprof
    gperftools
    llvmPackages_12.llvm # llvm-symbolizer
    llvmPackages_12.clang # to link core libs
  ];
  # Automate process of extracting correct paths to binaries. This approach
  # works despite the fact that there might be multiple different versions of
  # the pkg of interest, as each version has its own unique hash.
  shellHook = ''
    clang_dir=$(ls -l /nix/store/ | grep ${llvmPackages_12.clang.pname + "-" +
      llvmPackages_12.clang.version} | grep '^d' | awk '/ / {print $NF}')
    export PATH="/nix/store/$clang_dir/bin:$PATH"

    pprof_dir=$(ls -l /nix/store/ | grep ${pprof.pname + "-" + pprof.version} \
      | grep '^d' | awk '/ / {print $NF}')
    export PATH="/nix/store/$pprof_dir/bin:$PATH"
  '';
}
```
2. In a folder, create the following files for the testcase:
```cpp
// lib.cpp
long long int factorial(long long int m_nValue) {
  long long int result=m_nValue;
  long long int result_next;
  long long int pc = m_nValue;
  do {
    result_next = result*(pc-1);
    result = result_next;
    pc--;
  } while(pc>2);
  m_nValue = result;
  return m_nValue;
}

int foo() {
  int m = 0;
  for (int i = 1; i < 100000; ++i)
    m += factorial(i);
  return m;
}
```
```cpp
// main.cpp
#include <iostream>

int foo();

int main(void) {
  std::cout << "Hello\n";
  int out = foo();
  std::cout << out << std::endl;
  return EXIT_SUCCESS;
}
```
3. Compile and link to generate final binary
```console
$ clang++ -Wall -g -Og -fno-omit-frame-pointer -c lib.cpp -o lib.o
$ clang++ -Wall -g -Og -fno-omit-frame-pointer -dynamiclib -o liblib.dylib lib.o
$ clang++ -Wall -g -Og -fno-omit-frame-pointer -c main.cpp -o main.o
$ clang++ -o main main.o lib.o -L. -llib -lprofiler
```
4. View load commands (specifically `LC_UUID`)
```console
$ otool -l main | grep -A 2 LC_UUID
# nothing is printed
```
### Expected behavior

A proper UUID is generated for the final binary, similar to,
```console
$ otool -l main | grep -A 2 LC_UUID
    cmd LC_UUID
 cmdsize 24
    uuid 198BC9BF-DEBF-3D1E-A6D2-FDFF46E4BFEB
```
This will ensure that running `dsymutil <path/to/binary>` (on darwin-based systems), copies over the `UUID` into the `dSYM` bundle.

### Screenshots

N.A.

### Additional context

For background on how I first "discovered" the issue: https://github.com/google/pprof/issues/647

### Notify maintainers

Since you folks are listed as maintainers: @lovek323 @raskin @dtzWill @primeos

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(ayushkarnawat): `"darwin-20.09pre246307.9b8530e3721, nixpkgs-21.03pre250093.0da76dab4c2"`
 - nixpkgs: `/Users/ayushkarnawat/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141838
