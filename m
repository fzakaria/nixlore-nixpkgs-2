From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-config-5.15.12 does not build
Date: Tue, 04 Jan 2022 17:34:02 +0000
Message-ID: <153493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153493
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
GOT:
GOT: #
GOT: # configuration written to .config
GOT: #
GOT: make[1]: Leaving directory '/build/linux-5.15.12/build'
GOT: make: Leaving directory '/build/linux-5.15.12'
warning: unused option: BPF_LSM
warning: unused option: EXT4_ENCRYPTION
warning: unused option: F2FS_FS_ENCRYPTION
warning: unused option: KEXEC_FILE
warning: unused option: NUMA
warning: unused option: RCU_PERF_TEST
warning: unused option: SWIOTLB_XEN
error: unused option: X86_SGX
error: unused option: X86_SGX_KVM
warning: unused option: XEN_BALLOON_MEMORY_HOTPLUG
warning: unused option: XEN_DOM0
warning: unused option: XEN_EFI
warning: unused option: XEN_HAVE_PVMMU
warning: unused option: XEN_MCE_LOG
warning: unused option: XEN_SCRUB_PAGES
warning: unused option: XEN_SELFBALLOONING
warning: unused option: XEN_STUB
warning: unused option: XEN_TMEM
```

I'm running recent master, commit `79e19b4361cdb7ab025f10dc195058294f87535f`: "python38Packages.vt-py: 0.11.0 -> 0.12.0".
I have no linux kernel config, other than using the xanmod kernel.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the described commit
2. Try to build linux-config i guess
3. You should see this error, if you don't maybe try to use the xanmod kernel in boot.kernelPackages

### Notify maintainers
https://github.com/NixOS/nixpkgs/pull/147693 might be at fault

@veehaitch @Mic92 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `""`
 - channels(nix): `""`
 - nixpkgs: `/nix/store/qynpx9m3aw41m3md91nqp0477fiwf6c8-qzvq1qdksi99hldiqfgr4kk57dha4i41-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153493
