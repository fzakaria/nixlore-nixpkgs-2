From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram: modprobe: ERROR: could not insert 'zram': Invalid argument
Date: Wed, 17 Nov 2021 16:05:23 +0000
Message-ID: <146383.c971724781@nixpkgs.nixlore.dev>
In-Reply-To: <146383@nixpkgs.nixlore.dev>
References: <146383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146383#issuecomment-971724781
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find `zram` in [these](https://github.com/NixOS/nixpkgs/blob/34fdd877ea9cca8bc21edf557ae2ed7690a29bf3/pkgs/os-specific/linux/kmod/default.nix#L7) paths:
```console
~ on  laptop [✘!?] 
❯ find /run/booted-system/kernel-modules/ -iname "*zram*"

~ on  laptop [✘!?] 
❯ find /run/current-system/kernel-modules/ -iname "*zram*"

~ on  laptop
```

It is there where the kernel is:
```console
❯ ll /run/current-system/kernel
lrwxrwxrwx 1 root root 65 Jan  1  1970 /run/current-system/kernel -> /nix/store/c75py4jxvjxcyxys9kfc9l5yxsl8d1d0-linux-5.14.16/bzImage
~ on  laptop
❯ find /nix/store/c75py4jxvjxcyxys9kfc9l5yxsl8d1d0-linux-5.14.16 -iname "*zram*"
/nix/store/c75py4jxvjxcyxys9kfc9l5yxsl8d1d0-linux-5.14.16/lib/modules/5.14.16-lqx1/kernel/drivers/block/zram
/nix/store/c75py4jxvjxcyxys9kfc9l5yxsl8d1d0-linux-5.14.16/lib/modules/5.14.16-lqx1/kernel/drivers/block/zram/zram.ko.xz
```
