From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ruff` causes Illegal instruction: 4 on `x86_64-darwin`
Date: Sun, 26 Mar 2023 14:08:00 +0000
Message-ID: <223252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223252
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[ruff](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/ruff/default.nix) `0.0.259` causes  **Illegal instruction: 4** on x86 darwin.

### Steps To Reproduce

On a few recent nixos-unstable commits, e.g.:

```console
$ nix shell --no-use-registries github:NixOS/nixpkgs/8f40f2f90b9c9032d1b824442cfbbe0dbabd0dbd#ruff -c ruff
Illegal instruction: 4

$ nix shell github:NixOS/nixpkgs/8f40f2f90b9c9032d1b824442cfbbe0dbabd0dbd#ruff -c which ruff
/nix/store/vrxifpk5bhdgrq28qn9yna63c4w62v08-ruff-0.0.259/bin/ruff
```

### Expected behavior

`ruff` outputs command line options.

### Additional context

I wonder how it interacts with `rustPlatform` or it's a problem in the package. Impurity was a reason for similar problems (https://github.com/NixOS/nixpkgs/issues/58950). 

I rebuilt `ruff` in gh runners, which worked fine: https://github.com/ahirner/nix-trickle/commit/5610568dfae8633ef6228df3619bffd9a12b000c
A local cargo release build of `ruff` works. 
An older version from the binary cache works as well:
```console
$ nix shell --no-use-registries github:NixOS/nixpkgs/a1291d0d020a200c7ce3c48e96090bfa4890a475#ruff -c ruff --version
ruff 0.0.244
```

### Notify maintainers

@figsoda 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"nixpkgs"`
 - channels(user): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

I'm running darwin-nixos and the system is somehow reported wrongly.
![system_info](https://user-images.githubusercontent.com/6055037/227780911-05a2430d-9c1e-40dd-97e3-7b49e9f62130.jpg)

```
$ sysctl -a | grep 'machdep.cpu.*features'
machdep.cpu.features: FPU VME DE PSE TSC MSR PAE MCE CX8 APIC SEP MTRR PGE MCA CMOV PAT PSE36 CLFSH DS ACPI MMX FXSR SSE SSE2 SS HTT TM PBE SSE3 PCLMULQDQ DTES64 MON DSCPL VMX EST TM2 SSSE3 FMA CX16 TPR PDCM SSE4.1 SSE4.2 x2APIC MOVBE POPCNT AES PCID XSAVE OSXSAVE SEGLIM64 TSCTMR AVX1.0 RDRAND F16C
machdep.cpu.leaf7_features: RDWRFSGS TSC_THREAD_OFFSET SGX BMI1 AVX2 FDPEO SMEP BMI2 ERMS INVPCID FPU_CSDS AVX512F AVX512DQ RDSEED ADX SMAP AVX512IFMA CLFSOPT IPT AVX512CD SHA AVX512BW AVX512VL AVX512VBMI UMIP PKU GFNI VAES VPCLMULQDQ AVX512VNNI AVX512BITALG AVX512VPOPCNTDQ RDPID SGXLC FSREPMOV MDCLEAR IBRS STIBP L1DF ACAPMSR SSBD
machdep.cpu.extfeatures: SYSCALL XD 1GBPAGE EM64T LAHF LZCNT PREFETCHW RDTSCP TSCI
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223252
