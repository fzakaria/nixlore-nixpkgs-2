From: "sandikata" <sandikata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: openGL does not work with Nvidia GPUs
Date: Wed, 22 Jun 2022 05:29:40 +0000
Message-ID: <164436.c1162659287@nixpkgs.nixlore.dev>
In-Reply-To: <164436@nixpkgs.nixlore.dev>
References: <164436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164436#issuecomment-1162659287
X-GitHub-Login: sandikata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I had the same issue with Gentoo. I solved this by downgrading the proprietary driver from version 510 to 470. I have a 1660Ti.
> 
> Hope this helps. CD

Hello, and have you got it to work with virtio-gpu ?

`#!/bin/bash
sudo qemu-system-x86_64 -enable-kvm -cpu max -smp cores=4,threads=1,sockets=1 -m 8192 -device virtio-vga-gl -display gtk,gl=on -device ES1370 -boot menu=on -drive file=fedora36.qcow,if=virtio,cache=none,aio=threads,format=qcow2 -net nic,model=virtio,macaddr=EE:00:D3:47:FE:51 -net bridge,br=br0 -device virtio-tablet-pci -chardev qemu-vdagent,id=ch1,name=vdagent,clipboard=on -device virtio-serial-pci -device virtserialport,chardev=ch1,id=ch1,name=com.redhat.spice.0 -name "Fedora 36" -daemonize -bios /usr/share/edk2-ovmf/OVMF_CODE.fd -cdrom /home/rosen/Свалени/iso/rhel-baseos-9.0-x86_64-dvd.iso`

As it leads to black screen. If it fix this issue i am about to think of downgrade the driver (using gentoo as well), or just to go back to AMD GPU's which just works.
