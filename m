From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: river isn't reproducible, and possibly everything that uses zig
Date: Sun, 16 May 2021 01:35:08 +0000
Message-ID: <123187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123187
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running river on nixos unstable [(link to a derivation)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/river/default.nix) results in this error:
```
›river
Illegal instruction at address 0xIllegal instruction (core dumped)
```
which is caused by this instruction: `vpbroadcastb ymm0,BYTE PTR [rbx+0x21]`
It is an [AVX2 instruction](https://www.felixcloutier.com/x86/vpbroadcast), and i'm using AMD FX 6350, which only supports regular AVX

It seems that zig basically uses something like `-march=native` by default, which is questionable to say at least.
I couldn't find an easy way to fix it, so i will leave this as an issue.

All other zig packages are possibly affected too, needs verification.

**To Reproduce**
Steps to reproduce the behavior:
1. ```
   > nix shell n#river -c sh -c 'nix run n#elfx86exts $(which river)'
   MODE64 (pop)
   AVX (vmovups)
   NOVLX (vmovups)
   CMOV (cmovb)
   BMI2 (mulx)
   AVX2 (vpbroadcastq)
   BMI (andn)
   SSE2 (pause)
   CPU Generation: Unknown
   ```
2. ```
   > nix build n#river --no-substitute --rebuild
   error: derivation '/nix/store/xbbhnvr9apag5y979qsihj9d613bac75-river-unstable-2021-05-07.drv' may not be deterministic: 
   output '/nix/store/l9n6na4xly0pbjic4a7sbvvhn78z02cs-river-unstable-2021-05-07' differs
    ```
###### note: Ideally there needs to be a VM test.

**Expected behavior**
Doesn't use AVX2, build is reproducible.

**Notify maintainers**
@branwright1

**Metadata**
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - river
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123187
