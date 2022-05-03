From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix spice-gtk dependency
Date: Tue, 03 May 2022 07:37:12 +0000
Message-ID: <171311.c1115817720@nixpkgs.nixlore.dev>
In-Reply-To: <171311@nixpkgs.nixlore.dev>
References: <171311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171311#issuecomment-1115817720
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is strange, I haven't seen any issues with OVMF before or after fixing the spicy reference.

For reference, after building and installing this version of the package from a checkout of my nixpkgs fork, I get the following kind of output when successfully running quickemu:

```shell
ian@ians-tuxedo:~/Quickemu $ which quickemu
/home/ian/.nix-profile/bin/quickemu
ian@ians-tuxedo:~/Quickemu $ quickemu --vm ubuntu-22.04.conf --display spice
Quickemu 3.15 using /nix/store/gj7hrpm1kbxdn2hyh2ivhv6h6l6mayv7-qemu-7.0.0/bin/qemu-system-x86_64 v7.0.0
 - Host:     "NixOS 22.05 (Quokka)" running Linux 5.15 (ians-tuxedo)
 - CPU:      AMD Ryzen 9 3900 12-Core Processor
 - CPU VM:   1 Socket(s), 4 Core(s), 2 Thread(s), 32G RAM
 - BOOT:     EFI (Linux), OVMF (/nix/store/cz7bwyczyfb8y2n1q62vp7ljf2ds6wpl-OVMF-202202-fd/FV/OVMF_CODE.fd), SecureBoot (off).
 - Disk:     ubuntu-22.04/disk.qcow2 (16G)
 - Display:  SPICE, qxl-vga, GL (on), VirGL (off)
 - ssh:      On host:  ssh user@localhost -p 22220
 - SPICE:    On host:  spicy --title "ubuntu-22.04" --port 5930 --spice-shared-dir /home/ian/Public
 - WebDAV:   On guest: dav://localhost:9843/
 - 9P:       On guest: sudo mount -t 9p -o trans=virtio,version=9p2000.L,msize=104857600 Public-ian ~/Public
qxl_send_events: spice-server bug: guest stopped, ignoring
 - Process:  Starting ubuntu-22.04.conf as ubuntu-22.04 (2394372)
ian@ians-tuxedo:~/Quickemu $
```
