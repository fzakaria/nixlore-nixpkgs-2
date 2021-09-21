From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Tue, 21 Sep 2021 16:53:33 +0000
Message-ID: <134913.c924172755@nixpkgs.nixlore.dev>
In-Reply-To: <134913@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#issuecomment-924172755
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take I look, but I tested the installation with upstream's own cmake test and it is fine:

```
$ cd ~/src/repos/glm/test/cmake

$ nix-shell -I nixpkgs=$HOME/src/repos/nixpkgs -p glm cmake

[nix-shell:~/src/repos/glm/test/cmake]$ echo $buildInputs
/nix/store/hfd22c9w2m0zh60pzpxava93wb8c0j1g-glm-0.9.9.8 /nix/store/vd7nmzh2pmi0bw35i0gj9m5zh9q1bhc9-cmake-3.21.2

[nix-shell:~/src/repos/glm/test/cmake]$ cat CMakeLists.txt
cmake_minimum_required(VERSION 3.2 FATAL_ERROR)
project(test_find_glm)

find_package(glm REQUIRED)

add_executable(test_find_glm test_find_glm.cpp)
target_link_libraries(test_find_glm glm::glm)

[nix-shell:~/src/repos/glm/test/cmake]$ cmake -S . -B build
-- The C compiler identification is Clang 7.1.0
-- The CXX compiler identification is Clang 7.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/9plx589i75lxgh52ixwjbhhmh5xfv13v-clang-wrapper-7.1.0/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/9plx589i75lxgh52ixwjbhhmh5xfv13v-clang-wrapper-7.1.0/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done
-- Generating done
-- Build files have been written to: /Users/smancill/src/repos/glm/test/cmake/build

[nix-shell:~/src/repos/glm/test/cmake]$ cmake --build build
[ 50%] Building CXX object CMakeFiles/test_find_glm.dir/test_find_glm.cpp.o
[100%] Linking CXX executable test_find_glm
[100%] Built target test_find_glm

[nix-shell:~/src/repos/glm/test/cmake]$ ./build/test_find_glm
matrix diagonal: 0.489152, 1.05934, -0.237555, 1
```
