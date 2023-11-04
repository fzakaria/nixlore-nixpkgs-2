From: "permezel" <permezel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen does not build on EFI systems, deprecated checks being performed
Date: Sat, 04 Nov 2023 02:51:34 +0000
Message-ID: <127404.c1793314656@nixpkgs.nixlore.dev>
In-Reply-To: <127404@nixpkgs.nixlore.dev>
References: <127404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127404#issuecomment-1793314656
X-GitHub-Login: permezel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had those set.  No difference.  On reflection, given that what I have so far does not appear to boot `Xen` first, I suspect the `Xen` kmods fail to load because they reject being loaded in a non-Xen-booted kernel.   Just checked the source.  Will only register the filesystem if `xen_domain()` returns non-zero, implying not running on bare metal.

I might get around to scrounging up the requisite  boot stages for the EFI boot and build myself a `Xen` kernel to load.  a few months ago I installed dom0 FreeBSD despite all the "xen can't boot EFI" history, and it came up without a hitch and ran, so that would be a good place to look as a reference.  Or I could just look at my `Qubes-Os` system....
```
-rw-r--r-- root/root   1020935 2023-10-10 10:00 boot/xen-4.14.6.gz
...
drwx------ root/root         0 1970-01-01 10:00 boot/efi/
drwx------ root/root         0 2023-08-03 19:52 boot/efi/EFI/
drwx------ root/root         0 2023-08-01 23:16 boot/efi/EFI/BOOT/
-rwx------ root/root    960472 2023-08-01 23:16 boot/efi/EFI/BOOT/BOOTX64.EFI
-rwx------ root/root     88296 2023-08-01 23:16 boot/efi/EFI/BOOT/fbx64.efi
-rwx------ root/root    860824 2023-08-01 23:16 boot/efi/EFI/BOOT/mmx64.efi
drwx------ root/root         0 2020-01-29 03:03 boot/efi/EFI/fedora/
drwx------ root/root         0 2023-10-26 08:31 boot/efi/EFI/qubes/
-rwx------ root/root   2555307 2023-10-10 10:00 boot/efi/EFI/qubes/xen.efi
drwx------ root/root         0 2019-04-18 10:00 boot/efi/EFI/qubes/fonts/
-rwx------ root/root   1870584 2019-04-18 10:00 boot/efi/EFI/qubes/grubx64.efi
-rwx------ root/root  36442839 2023-09-12 20:17 boot/efi/EFI/qubes/initramfs-6.4.7-1.qubes.fc32.x86_64.img
-rwx------ root/root     23489 2023-10-26 08:31 boot/efi/EFI/qubes/grub.cfg
-rwx------ root/root  36344314 2023-08-29 09:12 boot/efi/EFI/qubes/initramfs-6.3.9-1.qubes.fc32.x86_64.img
-rwx------ root/root   2555307 2023-10-10 10:00 boot/efi/EFI/qubes/xen-4.14.6.efi
```

Latest `Xen` for `NixOs` was 4.15.1.  I think they are up to 4.18 or so, so perhaps I will start with overlaying 4.18 just to get my feet wet with what is needed to build the `Xen` kernel.
