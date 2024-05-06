From: "yukula" <yukula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to access clang tools in clangStdenv
Date: Mon, 06 May 2024 16:09:59 +0000
Message-ID: <214945.c2096410048@nixpkgs.nixlore.dev>
In-Reply-To: <214945@nixpkgs.nixlore.dev>
References: <214945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214945#issuecomment-2096410048
X-GitHub-Login: yukula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gracicot Thank you so much. It has been driving me crazy for a couple of days. [CXX_SCAN_FOR_MODULES is 'ON' by default in cmake 3.28 ](https://www.kitware.com/import-cmake-the-experiment-is-over/)(. So it breaks compilation even if you do not use modules in the project.
### Example(unstable channel):
cmake 3.29 gets populated with current nixpkgs.
```nix
with import <nixpkgs> {};
pkgs.mkShell.override { stdenv = pkgs.llvmPackages_18.stdenv; } {
    packages = with pkgs; [ 
      cmake
    ];
}
```
```c++
#include <iostream>
int main()
{
  std::cout << "hello world\n";
  return 0;
}
```
```bash
> cmake ../ -GNinja
-- The CXX compiler identification is Clang 18.1.4
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/2p36b6gd1sy0s3z952rlylwdm3pari56-clang-wrapper-18.1.4/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done (0.3s)
-- Generating done (0.0s)

> ninja 
[1/4] Scanning /home/yukula/Proj/cppcamp/main.cxx for CXX dependencies
FAILED: CMakeFiles/hello.dir/main.cxx.o.ddi
"/nix/store/gyl04ilm9lvzy092a2sh27023d5r1b9r-clang-18.1.4/bin/clang-scan-deps" -format=p1689 -- /nix/store/2p36b6gd1sy0s3z952rlylwdm3pari56-clang-wrapper-18.1.4/bin/clang++   -std=gnu++20 -x c++ /home/yukula/Proj/cppcamp/main.cxx -c -o CMakeFiles/hello.dir/main.cxx.o -MT CMakeFiles/hello.dir/main.cxx.o.ddi -MD -MF CMakeFiles/hello.dir/main.cxx.o.ddi.d > CMakeFiles/hello.dir/main.cxx.o.ddi.tmp && mv CMakeFiles/hello.dir/main.cxx.o.ddi.tmp CMakeFiles/hello.dir/main.cxx.o.ddi
```
Now if I disable CXX_SCAN_FOR_MODULES:
```bash
> cmake ../ -GNinja -DCMAKE_CXX_SCAN_FOR_MODULES=OFF
-- The CXX compiler identification is Clang 18.1.4
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/2p36b6gd1sy0s3z952rlylwdm3pari56-clang-wrapper-18.1.4/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done (0.3s)
-- Generating done (0.0s)

> ninja
[2/2] Linking CXX executable hello

```### Workaround
```nix
with import <nixpkgs> {};
pkgs.mkShell.override { stdenv = pkgs.llvmPackages_18.stdenv; } {
    packages = with pkgs; [ 
      clang-tools_18 #https://github.com/NixOS/nixpkgs/issues/214945
      # ...
    ];
}
````
