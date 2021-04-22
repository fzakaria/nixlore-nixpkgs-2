From: "surajbarkale" <surajbarkale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Derivation deno v1.9.1 fails to build on macos because of rusty_v8
Date: Thu, 22 Apr 2021 00:10:17 +0000
Message-ID: <120122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120122
X-GitHub-Login: surajbarkale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Library `iconv` is not found when linking `rusty_v8` on macos.

**To Reproduce**
Execute `nix-shell -p deno` resulting in following output:
```
these derivations will be built:
  /nix/store/k5wjpysyyk4p6gsrhc0a9hh3sk0hvzjb-deno-1.9.1.drv

...

error: linking with `/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/cc` failed: exit code: 1
  |
  = note: "/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/cc" "-m64" "-arch" "x86_64" "-L" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.0.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.1.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.10.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.11.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.12.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.13.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.14.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.15.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.2.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.3.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.4.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.5.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.6.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.7.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.8.rcgu.o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.build_script_build.d3ok7sdo-cgu.9.rcgu.o" "-o" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/build/rusty_v8-8c8cb8d125f96ad1/build_script_build-8c8cb8d125f96ad1.2rwwxyjk7ycj560i.rcgu.o" "-Wl,-dead_strip" "-nodefaultlibs" "-L" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/deps" "-L" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/deps/libwhich-6ae8079487de1963.rlib" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/deps/libeither-6a99aeb4d7811743.rlib" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/deps/libfslock-6fb14ba75893c170.rlib" "/private/tmp/nix-build-deno-1.9.1.drv-0/source/target/release/deps/liblibc-682b843b95be369d.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libstd-0663ee2c1c537ca4.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libpanic_unwind-51315f7bcfa049eb.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libobject-ca0009034960ab56.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libaddr2line-64ee72358536cb5c.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libgimli-37ffdd8ede97efc7.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/librustc_demangle-483f19d8e4da8768.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libhashbrown-dc4b303f88932edd.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/librustc_std_workspace_alloc-92d38392fba41e6a.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libunwind-e5d8068e42c74666.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libcfg_if-22c964ee3d0265a5.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/liblibc-0a3a3c5b22954ea6.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/liballoc-0ddbdbad7d99e35c.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/librustc_std_workspace_core-f6456a5a8a2c2723.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libcore-6df2a021d0eda86a.rlib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-94ac56476cd78265.rlib" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm"
  = note: ld: library not found for -liconv
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
          

error: aborting due to previous error

error: could not compile `rusty_v8`
```

**Expected behavior**
Deno builds without errors on macos.

**Notify maintainers**
@06kellyjac

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"home-manager, nixpkgs-21.03pre257525.5101b357ec3"`
 - channels(suraj): `"home-manager, nixpkgs-21.05pre283745.93184413f21"`
 - nixpkgs: `/Users/suraj/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120122
