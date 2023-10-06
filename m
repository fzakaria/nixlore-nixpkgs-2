From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang incorrectly includes glibc include dir with `-nostdlibinc`
Date: Fri, 06 Oct 2023 15:12:06 +0000
Message-ID: <259397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259397
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is the documentation for [`-nostdlibinc`](https://clang.llvm.org/docs/CommandGuide/clang.html#cmdoption-nostdlibinc):

> Do not search the standard system directories for include files, but do search compiler builtin include directories.

Unfortunately, the Nix version of Clang does not respect this flag.

### Steps To Reproduce

1. `touch test.c`
2. Enter Nix shell: `nix-shell -p llvmPackages_16.clang`
3. Run `clang -v -c -o out.o -nostdlibinc test.c`

The listed include paths are as follows:
```
ignoring duplicate directory "/nix/store/d33bb3yzljk9ar2ba2igim25spnh48zp-compiler-rt-libc-16.0.6-dev/include"
ignoring duplicate directory "/nix/store/d33bb3yzljk9ar2ba2igim25spnh48zp-compiler-rt-libc-16.0.6-dev/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/d33bb3yzljk9ar2ba2igim25spnh48zp-compiler-rt-libc-16.0.6-dev/include
 /nix/store/sf4qqlrbvx6q0n7x2af411kj8f6ivj5q-clang-wrapper-16.0.6/resource-root/include
 /nix/store/dsiqnmrwxd1lyxhszzqppnx2rcfq8c9l-glibc-2.37-8-dev/include
End of search list.
```
The second path (`/nix/store/sf4qqlrbvx6q0n7x2af411kj8f6ivj5q-clang-wrapper-16.0.6/resource-root/include`) is correct (it's the builtins include path), the other two are not.

The output is exactly the same as when `-nostdlibinc` is not specified, so the option appears to be ignored.

### Expected behavior

The two extra paths (for compiler-rt-libc and glibc) should not be added to the include path.

### Additional context

I hit this bug while trying to get TinyGo to work correctly on NixOS. I can work around it using `-ffreestanding`, but it's an ugly workaround and should not be needed. (The workaround doesn't remove the extra include paths, rather it avoids them from interfering too much).

Also see https://github.com/NixOS/nixpkgs/issues/259386.

EDIT: the actual problem here is that the Clang built-in stdint.h will include the next stdint.h header if it exists, instead of using its own. But the glibc stdint.h file cannot be used while cross-compiling, while the Clang version can be. Normally `-nostdlibinc` fixes this.
`-ffreestanding` only works because that signals to the Clang built-in stdint.h file that it should not try to use the next stdint.h file if it exists. But `-ffreestanding` has some other side-effects that I'd like to avoid.

### Notify maintainers

@dtzWill @Ericson2314  @lovek323  @primeos @RaitoBezarius @rrbutani @sternenseemann

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.5.0-asahi-3-1-edge-ARCH, Arch Linux ARM, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259397
