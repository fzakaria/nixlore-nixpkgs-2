From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use custom filesystems inside a virtual machine with bootloader?
Date: Sun, 07 May 2023 19:45:01 +0000
Message-ID: <228572.c1537525635@nixpkgs.nixlore.dev>
In-Reply-To: <228572@nixpkgs.nixlore.dev>
References: <228572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228572#issuecomment-1537525635
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's not desirable to depend on the ordering of your disks, when you have multiple layers of abstraction, something can insert a disk before you and after you and all of your tests depending on vda, vdb, vdc, vdd, vde needs to be shifted by one disk or more.
> > Unless you have a compelling case, I never find any use of having _ordering_ for disks, you want to give them names and reference them through their names.
> 
> I agree, it would be best to be able to explicitly name the disk. But if we are using `qemu` for the virtual machine and creating virtual disks, then I think we have no option to enforce the disk name. It's not our choice, it's `qemu`'s design. But I'm not 100% sure about that. If it is possible to bind the name, then I'm 100% in favour of relying only on the name.

It's not a QEMU limitation, you never use disks before `udev` has kicked in, therefore you can always use `udev` to rename them.
It's our choice to not have those APIs.

> 
> > Can you detail more about your usecase? Because your example code mentioned a GPT partition table and UEFI boot. Are you trying to test legacy protective MBR partition table or stuff like that?
> 
> It's not that much different from the default setup. I just want to have one disk and possibly more partitions. The simplest example would be `boot` partition (for `/boot`), `root` partition (for `/`), `home` partition (for `/home`) and `swap` partition (for swap). And the reason I want more partitions inside the virtual machine is that I use more partitions in my physical machine setup and I want to match the two configurations as close as possible.

You are mentioning partitions, but I still don't see the need for partition table at the moment.

Note that also the "test VM with bootloader" is not devised to test your filesystem mapping, we cannot do this because we do not have the declarative information of your partitioning. Some projects existed in the past to achieve this (nixpart for example).

Right now, the best bet is `disko`, if it becomes part of NixOS, it is possible to invent a mode where we partition a layout, install NixOS in it and test your VM completely.

In the meantime, this *usecase* (testing your filesystem mapping) is unsupported and writing custom code yourself to make it work is probably not a good idea because you are not testing the filesystem mapping, you are testing you wrote the correct code to put your fs in the right situation and there's nothing that says when you reinstall this machine you will type the same commands.

Thus, `disko` seems the way forward on this usecase.
