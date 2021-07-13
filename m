From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang: darwin: apple silicon: linker fails with 'mktemp: illegal option -- p'
Date: Tue, 13 Jul 2021 21:11:54 +0000
Message-ID: <130132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130132
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When compiling a simple `.c` file with clang, the linker appears to call mktmp with `-p`.  On darwin, the `-p` option isn't recognised and so the linker fails.

**To Reproduce**
Steps to reproduce the behavior:

On a darwin machine:
```
nix-env -iA nixpkgs.llvm
nix-env -iA nkpkgs.clang

clang test.c
mktemp: illegal option -- p
usage: mktemp [-d] [-q] [-t prefix] [-u] template ...
       mktemp [-d] [-q] [-u] -t prefix
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)

clang -v test.c
clang version 11.1.0
Target: aarch64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/zlgr84n6ki656i3kx5f4l11wgr97v0z2-clang-11.1.0/bin
 "/nix/store/zlgr84n6ki656i3kx5f4l11wgr97v0z2-clang-11.1.0/bin/clang-11" -cc1 -triple arm64-apple-macosx11.0.0 -Wundef-prefix=TARGET_OS_ -Werror=undef-prefix -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -emit-obj -mrelax-all -disable-free -disable-llvm-verifier -discard-value-names -main-file-name main.c -mrelocation-model pic -pic-level 2 -mframe-pointer=non-leaf -fno-rounding-math -munwind-tables -fcompatibility-qualified-id-block-type-checking -target-cpu apple-a13 -target-feature +v8.3a -target-feature +crypto -target-feature +crc -target-feature +fullfp16 -target-feature +lse -target-feature +neon -target-feature +ras -target-feature +rdm -target-feature +rcpc -target-feature +zcm -target-feature +zcz -target-feature +sha2 -target-feature +aes -target-abi darwinpcs -fallow-half-arguments-and-returns -debugger-tuning=lldb -target-linker-version 530 -v -nostdsysteminc -resource-dir /nix/store/if8kkpzp72fcxwbkdnz0k6libhaqqm99-clang-wrapper-11.1.0/resource-root -idirafter /nix/store/34cs1nihk9lb8b6y02snbxja0vhmd43i-libSystem-11.0.0/include -internal-isystem /nix/store/if8kkpzp72fcxwbkdnz0k6libhaqqm99-clang-wrapper-11.1.0/resource-root/include -fdebug-compilation-dir /Users/matthew -ferror-limit 19 -stack-protector 1 -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fmax-type-align=16 -fcolor-diagnostics -o /var/folders/np/hdxg_hbs4xq3spsvdl1mx5m80000gn/T/main-2de089.o -x c main.c
clang -cc1 version 11.1.0 based upon LLVM 11.1.0 default target aarch64-apple-darwin20.5.0
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/if8kkpzp72fcxwbkdnz0k6libhaqqm99-clang-wrapper-11.1.0/resource-root/include
 /nix/store/34cs1nihk9lb8b6y02snbxja0vhmd43i-libSystem-11.0.0/include
End of search list.
 "/nix/store/if8kkpzp72fcxwbkdnz0k6libhaqqm99-clang-wrapper-11.1.0/bin/ld" -demangle -lto_library /nix/store/zlgr84n6ki656i3kx5f4l11wgr97v0z2-clang-11.1.0/lib/libLTO.dylib -no_deduplicate -dynamic -arch arm64 -platform_version macos 11.0.0 0.0.0 -o a.out -L/nix/store/34cs1nihk9lb8b6y02snbxja0vhmd43i-libSystem-11.0.0/lib -L/nix/store/kfnpkb6nyp0skh50lfxgibcj14qbyw8n-clang-11.1.0-lib/lib -L/nix/store/1f6f0ydnm6iyd2smyi9yzh4dk54s7pj6-libcxx-11.1.0/lib -no_uuid /var/folders/np/hdxg_hbs4xq3spsvdl1mx5m80000gn/T/main-2de089.o -arch arm64 -lSystem /nix/store/if8kkpzp72fcxwbkdnz0k6libhaqqm99-clang-wrapper-11.1.0/resource-root/lib/darwin/libclang_rt.osx.a
mktemp: illegal option -- p
usage: mktemp [-d] [-q] [-t prefix] [-u] template ...
       mktemp [-d] [-q] [-u] -t prefix
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
**Expected behavior**
compilation succeeds.

**Notify maintainers**

**Metadata**
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.5.0, macOS 11.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.14`
 - channels(matthew): `""`
 - channels(root): `"home-manager, nixpkgs-21.11pre301473.fb45fa64ae3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: clang
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130132
