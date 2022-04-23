From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Swiftshader not building
Date: Sat, 23 Apr 2022 17:31:55 +0000
Message-ID: <169980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169980
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The swiftshader derivation is not properly building.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...clone the nixpkgs repository master branch
2. ...nix-build -A swiftshader

### Expected behavior
The expected behaviour is for the derivation to build, but it doesn't giving:
```
[...]
[ 15%] [32mBuilding CXX object third_party/SPIRV-Tools/source/CMakeFiles/SPIRV-Tools-shared.dir/val/basic_block.cpp.o[0m
In file included from [01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:15[m[K:
In member function '[01m[Ksw::RGB9E5::operator unsigned int() const[m[K',
    inlined from '[01m[Kvirtual void MathTest_SharedExponentSparse_Test::TestBody()[m[K' at [01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:91:42[m[K:
[01m[K/build/SwiftShader-4ed9d34/src/System/../System/Half.hpp:115:68:[m[K [01;31m[Kerror: [m[K'[01m[K<anonymous>[m[K' is used uninitialized [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wuninitialized-Werror=uninitialized]8;;[m[K]
  115 |                 return *reinterpret_cast<const unsigned int *>(this[01;31m[K)[m[K;
      |                                                                    [01;31m[K^[m[K
[01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:[m[K In member function '[01m[Kvirtual void MathTest_SharedExponentSparse_Test::TestBody()[m[K':
[01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:91:56:[m[K [01;36m[Knote: [m[K'[01m[K<anonymous>[m[K' declared here
   91 |                 unsigned int val = RGB9E5(f, 0.0f, 0.0f[01;36m[K)[m[K;
      |                                                        [01;36m[K^[m[K
In file included from [01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:15[m[K:
In member function '[01m[Ksw::RGB9E5::operator unsigned int() const[m[K',
    inlined from '[01m[Kvirtual void MathTest_SharedExponentRandom_Test::TestBody()[m[K' at [01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:112:36[m[K:
[01m[K/build/SwiftShader-4ed9d34/src/System/../System/Half.hpp:115:68:[m[K [01;31m[Kerror: [m[K'[01m[K<anonymous>[m[K' is used uninitialized [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wuninitialized-Werror=uninitialized]8;;[m[K]
  115 |                 return *reinterpret_cast<const unsigned int *>(this[01;31m[K)[m[K;
      |                                                                    [01;31m[K^[m[K
[01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:[m[K In member function '[01m[Kvirtual void MathTest_SharedExponentRandom_Test::TestBody()[m[K':
[01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:112:50:[m[K [01;36m[Knote: [m[K'[01m[K<anonymous>[m[K' declared here
  112 |                 unsigned int val = RGB9E5(r, g, b[01;36m[K)[m[K;
      |                                                  [01;36m[K^[m[K
In file included from [01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:15[m[K:
In member function '[01m[Ksw::RGB9E5::operator unsigned int() const[m[K',
    inlined from '[01m[Kvirtual void MathTest_SharedExponentExhaustive_Test::TestBody()[m[K' at [01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:129:42[m[K:
[01m[K/build/SwiftShader-4ed9d34/src/System/../System/Half.hpp:115:68:[m[K [01;31m[Kerror: [m[K'[01m[K<anonymous>[m[K' is used uninitialized [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wuninitialized-Werror=uninitialized]8;;[m[K]
  115 |                 return *reinterpret_cast<const unsigned int *>(this[01;31m[K)[m[K;
      |                                                                    [01;31m[K^[m[K
[01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:[m[K In member function '[01m[Kvirtual void MathTest_SharedExponentExhaustive_Test::TestBody()[m[K':
[01m[K/build/SwiftShader-4ed9d34/tests/MathUnitTests/unittests.cpp:129:56:[m[K [01;36m[Knote: [m[K'[01m[K<anonymous>[m[K' declared here
  129 |                 unsigned int val = RGB9E5(f, 0.0f, 0.0f[01;36m[K)[m[K;
      |                                                        [01;36m[K^[m[K
cc1plus: all warnings being treated as errors
make[2]: *** [tests/MathUnitTests/CMakeFiles/math-unittests.dir/build.make:90: tests/MathUnitTests/CMakeFiles/math-unittests.dir/unittests.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2537: tests/MathUnitTests/CMakeFiles/math-unittests.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 15%] [32mBuilding CXX object third_party/SPIRV-Tools/source/CMakeFiles/SPIRV-Tools-shared.dir/val/construct.cpp.o[0m
[...]
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@expipiplus1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169980
