From: "smkuehnhold" <smkuehnhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swift fails to build: 'linux/cyclades.h' file not found
Date: Fri, 22 Oct 2021 01:05:41 +0000
Message-ID: <142531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142531
X-GitHub-Login: smkuehnhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to build the swift package, it inevitably fails at the same point in two of my machines. In particular, it seems to fail at the following point ([full logs](https://gist.github.com/smkuehnhold/ec01023cf7e47bb8fa5ac22a2e182db3)):
```
swift> /build/src/llvm-project/compiler-rt/lib/sanitizer_common/sanitizer_platform_limits_posix.cpp:133:10: fatal error: 'linux/cyclades.h' file not found
swift> #include <linux/cyclades.h>
swift>          ^~~~~~~~~~~~~~~~~~
swift> 1 error generated.
swift> [50/765][  6%][0.450s] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_allocator.cpp.op.o
swift> ninja: build stopped: subcommand failed.
swift> FAILED: tools/clang/runtime/compiler-rt-stamps/compiler-rt-build /build/build/buildbot_linux/llvm-linux-x86_64/tools/clang/runtime/compiler-rt-stamps/compiler-rt-build
swift> cd /build/build/buildbot_linux/llvm-linux-x86_64/tools/clang/runtime/compiler-rt-bins && /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/bin/cmake --build . && /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/bin/cmake -E touch /build/build/buildbot_linux/llvm-linux-x86_64/tools/clang/runtime/compiler-rt-stamps//compiler-rt-build
swift> ninja: build stopped: subcommand failed.
swift> ERROR: command terminated with a non-zero exit status 1, aborting
swift> ERROR: command terminated with a non-zero exit status 1, aborting
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Create the following flake.nix
```
{
  description = "My Swift Package";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
  };


  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    defaultPackage."${system}" = pkgs.stdenv.mkDerivation {
      pname = "my-swift-package";
      version = "0.0.1";
      nativeBuildInputs = with pkgs; [ swift ];
    };
  };

}
```
2. Call `nix develop`
3. Wait a long time for it to ultimately fail with the above message.

### Expected behavior
I expect the swift package to successfully build.

### Additional context
I have not tried to build it using any other method than the way outlined in `Steps To Reproduce`

### Notify maintainers

@dtzWill @trepetti

### Metadata
```console
[*]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.66, NixOS, 21.05.3294.3397f0ede9e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-21.05.3294.3397f0ede9e"`
 - channels(smkuehnhold): `"home-manager-21.05, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: swift
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142531
