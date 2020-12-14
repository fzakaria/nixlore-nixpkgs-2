From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Mon, 14 Dec 2020 08:11:57 +0000
Message-ID: <97145.c744260802@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-744260802
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, so it turns out that the boot menu generation scripts for grub do indeed generate a second, otherwise empty initramfs. How exactly grub passes multiple initramfses still remains unclear to me. Meanwhile, the systemd-boot scripts do pre-concatenate the files to a single initramfs. Both approaches seem to work generally, lz4 and grub is the only combination that doesn't seem to work.

I think the bootloader just passes the path via the kernel cmdline? And to pass several, you simply specify the option multiple times on the cmdline. At least that is how it works for early microcode loading if I remember correctly.
Ah [here](https://wiki.archlinux.org/index.php/Microcode#Enabling_Intel_Microcode_Updates) is the arch wiki entry on microcode loading, they indeed pass several `initrd` options.
