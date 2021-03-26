From: "myrheimb" <myrheimb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GRUB 0.97 on a VPS
Date: Fri, 26 Mar 2021 08:40:53 +0000
Message-ID: <117669.c808041374@nixpkgs.nixlore.dev>
In-Reply-To: <117669@nixpkgs.nixlore.dev>
References: <117669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117669#issuecomment-808041374
X-GitHub-Login: myrheimb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for answering! 

Here's the output with `boot.loader.grub.version = 2;`.
It works but, unfortunately, it doesn't help since GRUB is actually 0.97 and won't boot any GRUB 2 menu entries.
```bash
grub-install --recheck /dev/vda
Installing for i386-pc platform.
Installation finished. No error reported.
```

And here is the output from `boot.loader.grub.version = 1;`:
```bash
grub-install --recheck /dev/vda
Probing devices to guess BIOS drives. This may take a long time.
/dev/vda does not have any corresponding BIOS drive.
```

Here's the content of `/boot/grub/device.map` which I've tried manually adding the drives to before, but it gets overwritten when running `nixos-rebuild`.
```bash
[  8:38AM ]  [ root@nixos:~ ]
 $ cat /boot/grub/device.map                   
(fd0)	/dev/fd0
```
