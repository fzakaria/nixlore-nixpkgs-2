From: "benjaminmordaunt" <benjaminmordaunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.aarch64-embedded.llvmPackages_16.stdenv.mkDerivation failure
Date: Sat, 03 Jun 2023 00:01:22 +0000
Message-ID: <235675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235675
X-GitHub-Login: benjaminmordaunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behaviour:

1. Create a `default.nix` that tries to use cross LLVM 16 for aarch64:
```
{
  pkgs ? import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/refs/tags/23.05.tar.gz";
  }) {}
}:
pkgs.pkgsCross.aarch64-embedded.llvmPackages_16.stdenv.mkDerivation rec {
  # ...
}
```

### Build log

```
CMake Error at /nix/store/x27c0x6982aj1ycrywlr7pl7piz3cqjj-cmake-3.25.3/share/cmake-3.25/Modules/CMakeTestCCompiler.cmake:70 (message):
  The C compiler

    "/nix/store/fsq4m4kbm56zv6rnnksz3x7jp4ifvzny-aarch64-none-elf-clang-wrapper-16.0.1/bin/aarch64-none-elf-clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /tmp/nix-build-redacted-aarch64-none-elf-0.0.1-a0.drv-0/redacted/build/CMakeFiles/CMakeScratch/TryCompile-vO4Ibn

    Run Build Command(s):/nix/store/57q4yydmc8nfbfwhdgz091b1fs9k4af5-ninja-1.11.1/bin/ninja cmTC_9b97e && [1/2] Building C object CMakeFiles/cmTC_9b97e.dir/testCCompiler.c.obj
    [2/2] Linking C executable cmTC_9b97e
    FAILED: cmTC_9b97e
    : && /nix/store/fsq4m4kbm56zv6rnnksz3x7jp4ifvzny-aarch64-none-elf-clang-wrapper-16.0.1/bin/aarch64-none-elf-clang   CMakeFiles/cmTC_9b97e.dir/testCCompiler.c.obj -o cmTC_9b97e   && :
    clang-16: error: unable to execute command: Executable "ld.lld" doesn't exist!
    clang-16: error: ld.lld command failed with exit code 1 (use -v to see invocation)
    ninja: build stopped: subcommand failed.





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:4 (project)
```

### Additional context

Seems that it cannot find ld.lld?

### Notify maintainers

@dtzWill @Ericson2314 @lovek323 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235675
