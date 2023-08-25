From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: fix build
Date: Fri, 25 Aug 2023 04:55:13 +0000
Message-ID: <251132.c1692756505@nixpkgs.nixlore.dev>
In-Reply-To: <251132@nixpkgs.nixlore.dev>
References: <251132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251132#issuecomment-1692756505
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git checkout master (430b94c3a247de57e76abcf4a6c851748e075533)
nix-build -A python3.pkgs.mmcv
```
```
  File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/cpp_extension.py", line 843, in build_extensions
    build_ext.build_extensions(self)
  File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/command/build_ext.py", line 467, in build_extensions
    self._build_extensions_serial()
  File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/command/build_ext.py", line 493, in _build_extensions_serial
    self.build_extension(ext)
  File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/build_ext.py", line 246, in build_extension
    _build_ext.build_extension(self, ext)
  File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/command/build_ext.py", line 548, in build_extension
    objects = self.compiler.compile(
  File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/cpp_extension.py", line 658, in unix_wrap_ninja_compile
    _write_ninja_file_and_compile_objects(
  File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/cpp_extension.py", line 1574, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
  File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/cpp_extension.py", line 1909, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension
/nix/store/fmv92wqvryrn9xmd3farz5lb03z65z46-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/kdivya8yszggy1f7kw4dj4g05fv3yfcb-python3.10-mmcv-2.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/command/build_ext.py", line 548, in build_extension
       >     objects = self.compiler.compile(
       >   File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/cpp_extension.py", line 658, in unix_wrap_ninja_compile
       >     _write_ninja_file_and_compile_objects(
       >   File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/cpp_extension.py", line 1574, in _write_ninja_file_and_compile_objects
       >     _run_ninja_build(
       >   File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/cpp_extension.py", line 1909, in _run_ninja_build
       >     raise RuntimeError(message) from e
       > RuntimeError: Error compiling objects for extension
       > /nix/store/fmv92wqvryrn9xmd3farz5lb03z65z46-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/kdivya8yszggy1f7kw4dj4g05fv3yfcb-python3.10-mmcv-2.0.0.drv'.

```
```
FAILED: /build/source/build/temp.linux-x86_64-cpython-310/mmcv/ops/csrc/pytorch/pybind.o 
g++ -MMD -MF /build/source/build/temp.linux-x86_64-cpython-310/mmcv/ops/csrc/pytorch/pybind.o.d -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/6683g7wm2yd44vybf580xfxxh09vjp9b-libxcrypt-4.4.36/include -fPIC -I/build/source/mmcv/ops/csrc/common -I/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/include -I/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/include/torch/csrc/api/include -I/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/include/TH -I/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/include/THC -I/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/include/python3.10 -c -c /build/source/mmcv/ops/csrc/pytorch/pybind.cpp -o /build/source/build/temp.linux-x86_64-cpython-310/mmcv/ops/csrc/pytorch/pybind.o -std=c++14 -DTORCH_API_INCLUDE_EXTENSION_H '-DPYBIND11_COMPILER_TYPE="_gcc"' '-DPYBIND11_STDLIB="_libstdcpp"' '-DPYBIND11_BUILD_ABI="_cxxabi1017"' -DTORCH_EXTENSION_NAME=_ext -D_GLIBCXX_USE_CXX11_ABI=1
In file included from /nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/include/torch/csrc/api/include/torch/python.h:11,
                 from /nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/include/torch/extension.h:6,
                 from /build/source/mmcv/ops/csrc/pytorch/pybind.cpp:2:
/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/include/torch/csrc/Exceptions.h:14:10: fatal error: pybind11/pybind11.h: No such file or directory
   14 | #include <pybind11/pybind11.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
```
once you add  pybind11, compilation will complete, and you will see the protobuf collision. I marked this MR as a draft. because I am not sure how best to deal with the collision with protobuf yet.
