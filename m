From: "g-w1" <g-w1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang compiling assembly assumes that it is x64
Date: Sun, 04 Apr 2021 20:33:19 +0000
Message-ID: <118506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118506
X-GitHub-Login: g-w1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`clang` on nixos interprets arm assembly as x64 (or some other arch) and cannot parse it correctly. As well as not knowing the mcpu argument.

**To Reproduce**
Steps to reproduce the behavior:
`boot.S`
```asm
.section ".text.boot"

.global _start

_start:
    mrc p15, #0, r1, c0, c0, #5
    and r1, r1, #3
    cmp r1, #0
    bne halt

    mov sp, #0x8000

    ldr r4, =__bss_start
    ldr r9, =__bss_end
    mov r5, #0
    mov r6, #0
    mov r7, #0
    mov r8, #0
    b       2f

1:
    stmia r4!, {r5-r8}

2:
    cmp r4, r9
    blo 1b

    ldr r3, =main
    blx r3

halt:
    wfe
    b halt
```
`nix-shell -p clang_11`
`clang -target arm--eabi boot.S -ffreestanding -fpic -mcpu=arm1176jzf-s -nostdlib -c`
```
/tmp
❯ nix-shell -p clang_11
/tmp via ❄️  impure
❯ clang -target arm--eabi boot.S -ffreestanding -fpic -mcpu=arm1176jzf-s -nostdlib -c
clang-11: warning: argument unused during compilation: '-mcpu=arm1176jzf-s' [-Wunused-command-line-argument]
boot.S:6:14: error: unknown token in expression
    mrc p15, #0, r1, c0, c0, #5
             ^
boot.S:7:17: error: unknown token in expression
    and r1, r1, #3
                ^
boot.S:8:13: error: unknown token in expression
    cmp r1, #0
            ^
boot.S:9:5: error: invalid instruction mnemonic 'bne'
    bne halt
    ^~~
boot.S:11:13: error: unknown token in expression
    mov sp, #0x8000
            ^
boot.S:13:13: error: unknown token in expression
    ldr r4, =__bss_start
            ^
boot.S:14:13: error: unknown token in expression
    ldr r9, =__bss_end
            ^
boot.S:15:13: error: unknown token in expression
    mov r5, #0
            ^
boot.S:16:13: error: unknown token in expression
    mov r6, #0
            ^
boot.S:17:13: error: unknown token in expression
    mov r7, #0
            ^
boot.S:18:13: error: unknown token in expression
    mov r8, #0
            ^
boot.S:19:5: error: invalid instruction mnemonic 'b'
    b 2f
    ^
boot.S:22:13: error: unexpected token in argument list
    stmia r4!, {r5-r8}
            ^
boot.S:25:5: error: unknown use of instruction mnemonic without a size suffix
    cmp r4, r9
    ^
boot.S:26:5: error: invalid instruction mnemonic 'blo'
    blo 1b
    ^~~
boot.S:28:13: error: unknown token in expression
    ldr r3, =main
            ^
boot.S:29:5: error: invalid instruction mnemonic 'blx'
    blx r3
    ^~~
boot.S:32:5: error: invalid instruction mnemonic 'wfe'
    wfe
    ^~~
boot.S:33:5: error: invalid instruction mnemonic 'b'
    b halt
    ^
/tmp via ❄️  impure
❯ nixos-version
20.09.3728.cadb0637829 (Nightingale)
/tmp via ❄️  impure
❯
```

**Expected behavior**
```
[nix-shell:/tmp]$ clang -target arm--eabi boot.S -ffreestanding -fpic -mcpu=arm1176jzf-s -nostdlib -c
clang-11: warning: argument unused during compilation: '--gcc-toolchain=/nix/store/b3zsk4ihlpiimv3vff86bb5bxghgdzb9-gcc-9.2.0' [-Wunused-command-line-argument]

[nix-shell:/tmp]$ nixos-version
20.03.3327.1eea3719073 (Markhor)

[nix-shell:/tmp]$
```
**Additional context**
As you can see, on 20.03.3327.1eea3719073 it works fine, but on 20.09.3728.cadb0637829 it does not. It also seems like the newer version does not know the mcpu argument.
**Notify maintainers**
pinging @ggreif because it seems like they touched it last.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
/tmp via ❄️  impure
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.3728.cadb0637829 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3728.cadb0637829"`
 - channels(jacob): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118506
