From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] Cura 5.0
Date: Sat, 28 May 2022 20:22:20 +0000
Message-ID: <175191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175191
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://ultimaker.com/learn/ultimaker-cura-5-0-stable-release

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## TODO

* Get it to build
  * [x] Solve `The target name "clipper::clipper" is reserved or not valid for certain CMake features` https://github.com/NixOS/nixpkgs/issues/94555#issuecomment-1140307317
  * [x] Handle need for `Python_VERSION`
  * [x] Handle `libarcus` `No such file or directory` build failure:
    ```
    [ 75%] Linking CXX shared library libArcus.so
    [ 75%] Built target Arcus
    [ 87%] Building CXX object CMakeFiles/sip_pyArcus.dir/python/PythonMessage.cpp.o
    [100%] Linking CXX shared library pyArcus.so
    No such file or directory
    make[2]: *** [CMakeFiles/sip_pyArcus.dir/build.make:101: pyArcus.so] Error 1
    make[2]: *** Deleting file 'pyArcus.so'
    make[1]: *** [CMakeFiles/Makefile2:140: CMakeFiles/sip_pyArcus.dir/all] Error 2
    make: *** [Makefile:136: all] Error 2
    builder for '/nix/store/ign5qzsxyh3w7793y7hrp3ka2q1di6iy-python3.9-libarcus-5.0.0.drv' failed with exit code 2
    ```
    * `strace reveals:
      ```
      execve("/Scripts/sip-build", ["/Scripts/sip-build", "--pep484-pyi", "--no-protected-is-public"], 0x7fffffffc8a8 /* 93 vars */) = -1 ENOENT (No such file or directory)
      ```
      Seems to be https://github.com/Ultimaker/libArcus/issues/141
      * The solution here is to switch the nixpkgs dependency from `sip_4` to `sip`.
  * [x] Handle `libsavitar` `Permission denied` build failure:
    ```
    The project has been built.
    [100%] Built target sip_pySavitar
    Install the project...
    -- Install configuration: "Release"
    -- Installing: /nix/store/8hlxrxsabk802bxbshy9s6jh67fbrivp-python3.9-libsavitar-5.0.0/lib/libpugixml.a
    -- Installing: /nix/store/8hlxrxsabk802bxbshy9s6jh67fbrivp-python3.9-libsavitar-5.0.0/include/pugixml.hpp
    -- Installing: /nix/store/8hlxrxsabk802bxbshy9s6jh67fbrivp-python3.9-libsavitar-5.0.0/include/pugiconfig.hpp
    -- Installing: /nix/store/8hlxrxsabk802bxbshy9s6jh67fbrivp-python3.9-libsavitar-5.0.0/lib/cmake/pugixml/pugixml-config.cmake
    -- Installing: /nix/store/8hlxrxsabk802bxbshy9s6jh67fbrivp-python3.9-libsavitar-5.0.0/lib/cmake/pugixml/pugixml-config-release.cmake
    -- Installing: /nix/store/01kia41csjia67pry1rv828i9pvnnqfq-python3-3.9.12/lib/python3.9/site-packages/pySavitar.so
    CMake Error at cmake_install.cmake:65 (file):
      file INSTALL cannot copy file "/build/source/build/pySavitar.so" to
      "/nix/store/01kia41csjia67pry1rv828i9pvnnqfq-python3-3.9.12/lib/python3.9/site-packages/pySavitar.so":
      Permission denied.
    ```
   * That was the `sed` of `Python3_SITEARCH` against `cmake/SIPMacros.cmake` which no longer exists. Fixed the same way as the following point.
    * That's https://github.com/Ultimaker/libSavitar/commit/2e38a9d6bbf425616cb9686f93361d836a3d6128#diff-eac21c2947270bfb405e58165e66168f27710254d57932af6888b6af2ec9ea03L58
      * Can be solved using `Python_SITELIB_LOCAL`: https://github.com/Ultimaker/libSavitar/blob/c66d04c00ecb9f014e0bd696732518781276bd3e/CMakeLists.txt#L107-L108
  * [x] Get `curaengine` to build
    * Requires various patches because upstreams switch to `conan` seems to generate CMake targets that are not available without conan.
  * [ ] Get `cura` to build
  * [x] Package `PyQt6` required by `cura` at runtime

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175191
base-commit: 7f41534a1b6acccdd3137cfc2ffc56b75089aba3
