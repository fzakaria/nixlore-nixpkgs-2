From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix spice-gtk dependency
Date: Tue, 03 May 2022 12:17:32 +0000
Message-ID: <171311.c1116032820@nixpkgs.nixlore.dev>
In-Reply-To: <171311@nixpkgs.nixlore.dev>
References: <171311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171311#issuecomment-1116032820
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I believe this is due to the fact that I overrode the version of Quickemu I have installed to have SecrueBoot, and did not for this PR. I ran a fresh quickget of NixOS from the build result, and got the following error when running Quickemu:
```
Quickemu 3.15 using /nix/store/gj7hrpm1kbxdn2hyh2ivhv6h6l6mayv7-qemu-7.0.0/bin/qemu-system-x86_64 v7.0.0
 - Host:     "NixOS 22.05 (Quokka)" running Linux 5.17 (localhost.localdomain)
 - CPU:      11th Gen Intel(R) Core(TM) i7-1165G7 @ 2.80GHz
 - CPU VM:   1 Socket(s), 2 Core(s), 2 Thread(s), 8G RAM
 - BOOT:     EFI (Linux), OVMF (/nix/store/cz7bwyczyfb8y2n1q62vp7ljf2ds6wpl-OVMF-202202-fd/FV/OVMF_CODE.fd), SecureBoot (off).
 - Disk:     nixos-21.11-minimal/disk.qcow2 (16G)
             Just created, booting from nixos-21.11-minimal/latest-nixos-minimal-x86_64-linux.iso
 - Boot ISO: nixos-21.11-minimal/latest-nixos-minimal-x86_64-linux.iso
 - Display:  SDL, virtio-vga, GL (on), VirGL (on)
 - ssh:      On host:  ssh user@localhost -p 22220
 - SPICE:    On host:  spicy --title "nixos-21.11-minimal" --port 5930 --spice-shared-dir /home/fedx/Public
 - WebDAV:   On guest: dav://localhost:9843/
 - 9P:       On guest: sudo mount -t 9p -o trans=virtio,version=9p2000.L,msize=104857600 Public-fedx ~/Public
qemu-system-x86_64: Display spice is incompatible with the GL context
cat: nixos-21.11-minimal/nixos-21.11-minimal.pid: No such file or directory
 - Process:  Starting nixos-21.11-minimal.conf as nixos-21.11-minimal ()
```
I also get a flash of a VNC console before it goes away, which odd as well. 

I am not sure what is causing this error, but I see it on the version of Quickemu I have installed as well, so it's probably fine, and due to some system change I recently had (maybe the Nvidia drivers broke again).
