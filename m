From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.boot.biosUsb.x86_64-linux fails on hydra: "cpage out of range (5)"
Date: Wed, 04 May 2022 12:09:05 +0000
Message-ID: <170803.c1117236562@nixpkgs.nixlore.dev>
In-Reply-To: <170803@nixpkgs.nixlore.dev>
References: <170803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170803#issuecomment-1117236562
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a painful bisect I found the same commit as the person in the bug report: [b3fa857 "kvm: add support for reading tsc frequency from kvmclock"](https://github.com/coreboot/seabios/commit/b3fa857752dcffd84a770e4bfe265160f96ab08e).

I can say quite confidently that commenting out [this line](https://github.com/coreboot/seabios/blob/dc88f9b72df52b22c35b127b80c487e0b6fca4af/src/fw/paravirt.c#L118) (from that commit) or [this one](https://github.com/coreboot/seabios/blob/dc88f9b72df52b22c35b127b80c487e0b6fca4af/src/hw/timer.c#L132) makes the problem go away.

Also, sometimes instead of the cpage error I get ["non queue head request in async schedule"](https://github.com/qemu/qemu/blob/2e3408b3cc7de4e87a9adafc8c19bfce3abec947/hw/usb/hcd-ehci.c#L1581). This all seems to point at a concurrency/timing problem.

Command used to test the issue:
```
~/qemu/build/qemu-system-x86_64 -bios ~/seabios/out/bios.bin -device usb-ehci -blockdev driver=file,read-only=on,filename=./openSUSE-Tumbleweed-GNOME-Live-x86_64-Snapshot20220502-Media.iso,node-name=iso -device usb-storage,drive=iso,bootindex=0 -m 1024 -enable-kvm
```
hit Enter and wait a few seconds after "Loading initrd...".
