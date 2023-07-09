From: "arthur19q3" <arthur19q3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dragonflydb failed to build
Date: Sun, 09 Jul 2023 05:14:00 +0000
Message-ID: <242415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242415
X-GitHub-Login: arthur19q3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am trying to install a system-wide dragonflydb on a NixOS machine,  but some how have these errors

```shell
error: builder for '/nix/store/9fi0m1vfpaplhsknqabykakg7cg6fp9f-dragonflydb-0.1.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
> [69/315] Building CXX object _deps/abseil_cpp-build/absl/hash/CMakeFiles/absl_low_level_hash.dir/internal/low_level_hash.cc.o
> [70/315] Building CXX object _deps/abseil_cpp-build/absl/profiling/CMakeFiles/absl_exponential_biased.dir/internal/exponential_biased.cc.o
> [71/315] Building CXX object _deps/abseil_cpp-build/absl/strings/CMakeFiles/absl_strings.dir/ascii.cc.o
> [72/315] Building CXX object _deps/abseil_cpp-build/absl/numeric/CMakeFiles/absl_int128.dir/int128.cc.o
> [73/315] Building CXX object _deps/abseil_cpp-build/absl/flags/CMakeFiles/absl_flags_parse.dir/parse.cc.o
> [74/315] Performing patch step for 'gperf_project'
> [75/315] Performing build step for 'uring_project'
> ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/9fi0m1vfpaplhsknqabykakg7cg6fp9f-dragonflydb-0.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/h4312ah95a2ibdqyn2z6hqplx6z404x1-dragonflydb-0.1.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xsn00zqxl2yp1axmxqpj9i1gpyv9n294-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/div8wkld8fz3vfnczsin4683fbrfxf7i-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6wwm0sy7dcl0rahnm9w65na37n7nnsan-nixos-system-nixos-23.05.20230705.c99004f.drv' failed to build
```


any idea how can i build it?(this installation is attempted by  by appending dragonfly to   environment.systemPackages)
and there is an error message in the log:
```shell
[69/315] Performing install step for 'mimalloc_project'
FAILED: third_party/src/mimalloc_project-stamp/mimalloc_project-install /build/source/build/third_party/src/mimalloc_project-stamp/mimalloc_project-install
cd /build/source/build/third_party/src/mimalloc_project-build && /nix/store/fqfi0m3fw3szj3n99r5n359579808bh6-cmake-3.25.3/bin/cmake -P /build/source/build/third_party/src/mimalloc_project-stamp/mimalloc_project-i>
CMake Error at /build/source/build/third_party/src/mimalloc_project-stamp/mimalloc_project-install-Release.cmake:49 (message):
  Command failed: 1

   '/nix/store/fqfi0m3fw3szj3n99r5n359579808bh6-cmake-3.25.3/bin/cmake' '-Dmake=' '-Dconfig=' '-P' '/build/source/build/third_party/src/mimalloc_project-stamp/mimalloc_project-install-Release-impl.cmake'

  See also

    /build/source/build/third_party/src/mimalloc_project-stamp/mimalloc_project-install-*.log
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242415
