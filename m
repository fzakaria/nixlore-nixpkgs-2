From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM output reorganization makes bfd unable to find LLVMGold.so
Date: Mon, 17 May 2021 12:49:03 +0000
Message-ID: <123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123361
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Minimal reproducer for the issue is enabling LTO for clang-based builds:
```nix
with import ./. {};

runCommandWith {
  name = "test";
  stdenv = llvmPackages_11.stdenv;
  derivationArgs = {
    test = ''
      #include <stdio.h>
      int main() {
        puts("Hello");
        return 0;
      }
    '';
    passAsFile = [ "test" ];
  };
} ''
  $CC -o $out -flto -x c $testPath
''
```
```console
$ nix-build test.nix
these derivations will be built:
  /nix/store/54i5cxh7d4s3zx7p0kdbvpw14r8iaill-test.drv
building '/nix/store/54i5cxh7d4s3zx7p0kdbvpw14r8iaill-test.drv'...
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: /nix/store/5xn1kwilwh8m8zz8h0g0c4a4p20xib9j-clang-11.1.0/bin/../lib/LLVMgold.so: error loading plugin: /nix/store/5xn1kwilwh8m8zz8h0g0c4a4p20xib9j-clang-11.1.0/bin/../lib/LLVMgold.so: cannot open shared object file: No such file or directory
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/54i5cxh7d4s3zx7p0kdbvpw14r8iaill-test.drv' failed with exit code 1
error: build of '/nix/store/54i5cxh7d4s3zx7p0kdbvpw14r8iaill-test.drv' failed
```
Seems to affect all clang versions.

The culprit is likely this snippet: <https://github.com/NixOS/nixpkgs/blob/183350a3e1d7882838fd328538619f99d3ab51f4/pkgs/development/compilers/llvm/11/clang/default.nix#L68-L70>

Most likely the easiest fix is to link `LLVMGold.so` to `$out/lib/LLVMGold.so` for now. If everyone is okay with that, I can implement that fix for the current `staging-next` cycle. In the long term it may be possible to patch this behavior in clang.

cc @jonringer (release, staging-next) @Ericson2314 @thefloweringash (multiple outputs for LLVM)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123361
