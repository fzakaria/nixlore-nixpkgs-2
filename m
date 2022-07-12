From: "stanislavsay" <stanislavsay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs 28.1 crash when get list packages
Date: Tue, 12 Jul 2022 13:05:16 +0000
Message-ID: <180537.c1181736501@nixpkgs.nixlore.dev>
In-Reply-To: <180537@nixpkgs.nixlore.dev>
References: <180537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180537#issuecomment-1181736501
X-GitHub-Login: stanislavsay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm. The bug only reproduces when installing in QEMU, including when installing Arch in QEMU. When installed on a physical computer, there is no such problem. I use QEMU from Windows for personal reasons. I run it with the following parameters:
```console
START /B qemu-system-x86_64 -m 2048 -net nic,model=virtio-net-pci -net user,hostfwd=tcp::10022-:22 -boot d -hda \Distros\NixOS\nixos.qcow2 -accel whpx,kernel-irqchip=off -vga qxl -usb -device usb-tablet -display default,show-cursor=on
