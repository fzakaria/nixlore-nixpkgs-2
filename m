From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Tue, 02 Nov 2021 07:05:19 +0000
Message-ID: <144170.c957151713@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-957151713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream PR basically allows us to simplify the example code in https://github.com/jtojnar/cmake-snips#concatenating-paths-when-building-pkg-config-files to:

```cmake
cmake_path(APPEND libdir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_LIBDIR}")

configure_file(
  "${PROJECT_SOURCE_DIR}/my-project.pc.in"
  "${PROJECT_BINARY_DIR}/my-project.pc"
  @ONLY)
```

The downside, as observed above, is that it is only available in CMake 3.20, while projects often have `cmake_minimum_required(VERSION 3.x)` where `x` is close to `0`. Not sure if they just did not have time to modernize their build systems (modern CMake builds should be based around targets but projects often still use CMake 2 style systems) or they intentionally try to support ancient distros (for example, Debian Jessie whose support ended in June 2020 is stuck on 3.0).

For that reason, using the `JoinPaths` module from cmake-snips might be still needed for a long time.

The `cmake_path` also has the disadvantage that the paths are in the format of the build platform (I suspect the [docs](https://cmake.org/cmake/help/v3.22/command/cmake_path.html) are using host platform where they mean build platform and target platform where they mean host plaform in [GNU terminology](https://gcc.gnu.org/onlinedocs/gccint/Configure-Terms.html)):

> **Note:** The `cmake_path` command handles paths in the format of the build system (i.e. the host platform), not the target system. When cross-compiling, if the path contains elements that are not representable on the host platform (e.g. a drive letter when the host is not Windows), the results will be unpredictable. 

So it might accidentally preserve drive letter ( `root-name` in CMake terminology) when building on Windows for Unix host – for example, when the following project is configured with `-DCMAKE_INSTALL_LIBDIR=/usr/lib` (and `CMAKE_INSTALL_PREFIX` defaults to `c:/Program Files/${PROJECT_NAME}"`, `${pkglibdir}` will contain `c:/usr/lib/my-library`.

```cmake
project(my-library)
include(GNUInstallDirs)
cmake_path(APPEND pkglibdir ${CMAKE_INSTALL_PREFIX} ${CMAKE_INSTALL_LIBDIR} ${PROJECT_NAME})
```

Or the other way round, on Linux, it will happily append `c:/` to an existing path.

Though, to be fair, the function from cmake-snips avoided the first issue by only supporting Unix paths and suffered from the second issue as well.
