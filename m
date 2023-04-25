From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper should respect positional arguments after end of options
Date: Tue, 25 Apr 2023 13:14:23 +0000
Message-ID: <228136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228136
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

cc-wrapper should preserve positional arguments after the end of options marker `--`

This in-particular affects `clangd` which, starting at v13, started putting all files after the end of options marker in its invocations of `clang`.

### Steps To Reproduce
Steps to reproduce the behavior:

```
touch a.c
nix-shell -p clang
NIX_DEBUG=1 clang -c -- a.c
```

outputs:
```
❯ NIX_DEBUG=1 clang -c -- a.c
HARDENING: disabled flags: pie
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/hzfq4jkms0a7q2bbnhci57fbfysx93j9-clang-11.1.0/bin/clang:
  -fPIC
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -O2
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=2
  -fno-strict-overflow
  -target
  x86_64-unknown-linux-gnu
original flags to /nix/store/hzfq4jkms0a7q2bbnhci57fbfysx93j9-clang-11.1.0/bin/clang:
  -c
  --
  a.c
extra flags after to /nix/store/hzfq4jkms0a7q2bbnhci57fbfysx93j9-clang-11.1.0/bin/clang:
  -B/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/
  -idirafter
  /nix/store/wb2dlc8kpvrn960vq7j7c8822pi43n48-glibc-2.37-8-dev/include
  -B/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0
  --gcc-toolchain=/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0
  -B/nix/store/s3w54a8gljzvxw1j33x74rhbj6skh9na-clang-11.1.0-lib/lib
  -resource-dir=/nix/store/w6wz906vvh0s6x76mmsp2mvmd50vdxm8-clang-wrapper-11.1.0/resource-root
  -B/nix/store/w6wz906vvh0s6x76mmsp2mvmd50vdxm8-clang-wrapper-11.1.0/bin/
  -frandom-seed=9nn60ccym2
  -isystem
  /nix/store/gwg1y5095nnf8ff5kcbdkyn0p19xkygp-compiler-rt-libc-11.1.0-dev/include
  -isystem
  /nix/store/gwg1y5095nnf8ff5kcbdkyn0p19xkygp-compiler-rt-libc-11.1.0-dev/include
  -isystem
  /nix/store/gwg1y5095nnf8ff5kcbdkyn0p19xkygp-compiler-rt-libc-11.1.0-dev/include
clang-11: error: no such file or directory: '-B/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/'
clang-11: error: no such file or directory: '-idirafter'; did you mean '-idirafter'?
clang-11: error: no such file or directory: '-B/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0'
clang-11: error: no such file or directory: '--gcc-toolchain=/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0'; did you mean '--gcc-toolchain=/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0'?
clang-11: error: no such file or directory: '-B/nix/store/s3w54a8gljzvxw1j33x74rhbj6skh9na-clang-11.1.0-lib/lib'
clang-11: error: no such file or directory: '-resource-dir=/nix/store/w6wz906vvh0s6x76mmsp2mvmd50vdxm8-clang-wrapper-11.1.0/resource-root'; did you mean '-resource-dir=/nix/store/w6wz906vvh0s6x76mmsp2mvmd50vdxm8-clang-wrapper-11.1.0/resource-root'?
clang-11: error: no such file or directory: '-B/nix/store/w6wz906vvh0s6x76mmsp2mvmd50vdxm8-clang-wrapper-11.1.0/bin/'
clang-11: error: no such file or directory: '-frandom-seed=9nn60ccym2'; did you mean '-frandom-seed=9nn60ccym2'?
clang-11: error: no such file or directory: '-isystem'; did you mean '-isystem'?
clang-11: error: no such file or directory: '-isystem'; did you mean '-isystem'?
clang-11: error: no such file or directory: '-isystem'; did you mean '-isystem'?
clang-11: warning: /nix/store/wb2dlc8kpvrn960vq7j7c8822pi43n48-glibc-2.37-8-dev/include: 'linker' input unused [-Wunused-command-line-argument]
clang-11: warning: /nix/store/gwg1y5095nnf8ff5kcbdkyn0p19xkygp-compiler-rt-libc-11.1.0-dev/include: 'linker' input unused [-Wunused-command-line-argument]
clang-11: warning: /nix/store/gwg1y5095nnf8ff5kcbdkyn0p19xkygp-compiler-rt-libc-11.1.0-dev/include: 'linker' input unused [-Wunused-command-line-argument]
clang-11: warning: /nix/store/gwg1y5095nnf8ff5kcbdkyn0p19xkygp-compiler-rt-libc-11.1.0-dev/include: 'linker' input unused [-Wunused-command-line-argument]
```

### Expected behavior

cc-wrapper should not pass in options after `--`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228136
