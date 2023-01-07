From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxKernel.kernels: update
Date: Sat, 07 Jan 2023 10:58:25 +0000
Message-ID: <209050.c1374438443@nixpkgs.nixlore.dev>
In-Reply-To: <209050@nixpkgs.nixlore.dev>
References: <209050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209050#issuecomment-1374438443
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault linux_testing fails to build, because quite a lot of options were changed in the 6.2

Errors during the build:
```
linux-config> warning: unused option: ANDROID
linux-config> error: unused option: DRM_VMWGFX_FBCON
linux-config> error: unused option: EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER
linux-config> error: unused option: NFSD_V2_ACL
linux-config> error: unused option: RANDOM_TRUST_BOOTLOADER
linux-config> error: unused option: RANDOM_TRUST_CPU
linux-config> error: unused option: SQUASHFS_DECOMP_MULTI_PERCPU
```

Kernel commits:

- [DRM_VMWGFX_FBCON](https://github.com/torvalds/linux/commit/df42523c12f8d58a41f547f471b46deffd18c203)

- [EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER]( https://github.com/torvalds/linux/commit/e346bebbd36b1576a3335331fed61bb48c6d8823)

- [NFSD_V2_ACL](https://github.com/torvalds/linux/commit/2f3a4b2ac2f28b9be78ad21f401f31e263845214)

- [RANDOM_TRUST_CPU, RANDOM_TRUST_BOOTLOADER]( https://github.com/torvalds/linux/commit/b9b01a5625b5a9e9d96d14d4a813a54e8a124f4b)

- [SQUASHFS_DECOMP_MULTI_PERCPU](https://github.com/torvalds/linux/commit/80f784098ff44e086f68f0e8c98b6c6da8702ec4)

Why didn't CI catch this?
