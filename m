From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zlib fails to build on darwin due to test failure
Date: Fri, 11 Dec 2020 23:49:02 +0000
Message-ID: <106694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106694
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
zlib fails to build on darwin due to test failure

**To Reproduce**
```
nix-env -i zlib
```

**Expected behavior**
Successful build

**Screenshots**
```
running tests
================= testing zlib using node =================
Compiling a custom test
++ emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 test/example.c -DZ_SOLO libz.so.1.2.11 -I . -o example.js
emcc: error: libz.so.1.2.11: No such file or directory ("libz.so.1.2.11" was expected to be an input file, based on the commandline arguments provided)
+ exitHandler
+ exitCode=1
+ set +e
+ '[' -n '' ']'
+ ((  1 != 0  ))
+ runHook failureHook
+ local hookName=failureHook
+ shift
+ local 'hooksSlice=failureHooks[@]'
+ local hook
+ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
+ _eval '_callImplicitHook 0 failureHook'
+ declare -F '_callImplicitHook 0 failureHook'
+ eval '_callImplicitHook 0 failureHook'
++ _callImplicitHook 0 failureHook
++ local def=0
++ local hookName=failureHook
++ declare -F failureHook
++ type -p failureHook
++ '[' -n '' ']'
++ return 0
+ return 0
+ '[' -n '' ']'
+ exit 1
builder for '/nix/store/xac2391k3s55sygfgwmvln2qh9ps4zix-zlib-1.2.11.drv' failed with exit code 1
error: build of '/nix/store/xac2391k3s55sygfgwmvln2qh9ps4zix-zlib-1.2.11.drv' failed
```

**Additional context**
Happens on both x86_64 and M1.

**Notify maintainers**
None listed

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.9`
 - channels(spease): `"darwin"`
 - channels(root): `"nixpkgs-21.03pre257666.12beaac9337"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106694
