From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2020.3 -> 2020.4
Date: Sun, 01 Nov 2020 04:09:43 +0000
Message-ID: <102296.c720023593@nixpkgs.nixlore.dev>
In-Reply-To: <102296@nixpkgs.nixlore.dev>
References: <102296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102296#issuecomment-720023593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102296` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gromacsDoubleMpi
- gromacsMpi

  2 packages built:

- gromacs
- gromacsDouble
```
[100%] Building CXX object src/api/cpp/CMakeFiles/gmxapi.dir/system.cpp.o
[100%] Building CXX object src/api/cpp/CMakeFiles/gmxapi.dir/version.cpp.o
[100%] Building CXX object src/api/cpp/CMakeFiles/gmxapi.dir/workflow.cpp.o
[100%] Building CXX object src/api/cpp/CMakeFiles/gmxapi.dir/tpr.cpp.o
[100%] Linking CXX shared library ../../../lib/libgmxapi.dylib
ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
Undefined symbols for architecture x86_64:
  "_ompi_mpi_comm_world", referenced from:
      gmxapi::ContextImpl::launch(gmxapi::Workflow const&) in context.cpp.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/api/cpp/CMakeFiles/gmxapi.dir/build.make:269: lib/libgmxapi.0.1.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:2310: src/api/cpp/CMakeFiles/gmxapi.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
```
```
[100%] Building CXX object src/api/cpp/CMakeFiles/gmxapi.dir/version.cpp.o
[100%] Building CXX object src/api/cpp/CMakeFiles/gmxapi.dir/gmxapi.cpp.o
[100%] Building CXX object src/api/cpp/CMakeFiles/gmxapi.dir/workflow.cpp.o
[100%] Building CXX object src/api/cpp/CMakeFiles/gmxapi.dir/tpr.cpp.o
[100%] Linking CXX shared library ../../../lib/libgmxapi_mpi.dylib
ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
Undefined symbols for architecture x86_64:
  "_ompi_mpi_comm_world", referenced from:
      gmxapi::ContextImpl::launch(gmxapi::Workflow const&) in context.cpp.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/api/cpp/CMakeFiles/gmxapi.dir/build.make:269: lib/libgmxapi_mpi.0.1.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:2310: src/api/cpp/CMakeFiles/gmxapi.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
```
