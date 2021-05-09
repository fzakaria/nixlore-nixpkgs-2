From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Sun, 09 May 2021 22:32:45 +0000
Message-ID: <111034.c835912762@nixpkgs.nixlore.dev>
In-Reply-To: <111034@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#issuecomment-835912762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a Samsung EVO 960 250GB and it only appears with Friendly Core:
> 
> ```
> 01:00.0 Non-Volatile memory controller: Samsung Electronics Co Ltd NVMe SSD Controller SM981/PM981/PM983 (prog-if 02 [NVM Express])
> ```
> 
> Both Armbian and NixOS don't show anything.

This was a regression introduced sometime in Linux 5.9.x; the fix wasn't merged until 5.10.17:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=413a2353be6b420b35998de364f79cad24061da7

I confirmed that cherry-picking that one commit and rebuilding the DTB (no need to rebuild the kernel) makes the NVME reappear:

```
root@carnot:~# lsblk | grep nvme
nvme0n1           259:0    0 465.8G  0 disk
├─nvme0n1p1       259:1    0  93.1G  0 part
└─nvme0n1p2       259:2    0  46.6G  0 part
root@carnot:~# lspci
00:00.0 PCI bridge: Fuzhou Rockchip Electronics Co., Ltd RK3399 PCI Express Root Port
01:00.0 Non-Volatile memory controller: Samsung Electronics Co Ltd NVMe SSD Controller SM981/PM981
```


Sorry for posting here; I typed in a response to [the same question on Armbian's forum](https://forum.armbian.com/topic/7552-roc-rk3399-pc-renegade-elite/page/11/) but then it started making me jump through a bunch of hoops, captcha's, and click-the-email nonsense and I just gave up.
