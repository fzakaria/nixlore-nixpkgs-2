From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Wed, 03 Jul 2024 19:26:55 +0000
Message-ID: <239721.c2207034621@nixpkgs.nixlore.dev>
In-Reply-To: <239721@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#issuecomment-2207034621
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I've been successfully EFI booting my Pinebook Pro with Tow-Boot, systemd-boot and zboot. :rocket: These were the changes needed if somebody wants to test on another aarch64 machine: https://github.com/NixOS/nixpkgs/compare/master...fpletz:nixpkgs:arm64-zboot

To get this PR through the the door, I have fixed the formatting issue, rebased and added a commit restricting EFI_ZBOOT to aarch64 for now since I have tested the kernel builds correctly both the Image and the vmlinuz.efi. This is needed since otherwise the x86 build breaks. We should add new systems when they have been tested and thus not inadvertently break kernel builds of non-release architectures.

Current file sizes for aarch64:

```
70M	/boot/EFI/nixos/jvs0n8skfvzxixbaw74qmjz3df6m0znf-linux-6.9.7-Image.efi
17M	/boot/EFI/nixos/qgx88i268aq4ra1sd6xjzhdmsmxybny3-linux-6.9.7-vmlinuz.efi.efi
```

The extra `.efi` is added by `systemd-boot-builder.py`. :smirk:
