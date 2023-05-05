From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use custom filesystems inside a virtual machine with bootloader?
Date: Fri, 05 May 2023 14:55:56 +0000
Message-ID: <228572.c1536384017@nixpkgs.nixlore.dev>
In-Reply-To: <228572@nixpkgs.nixlore.dev>
References: <228572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228572#issuecomment-1536384017
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is complicated, do we want to have `makeItAVM :: NixOSConfig -> NixOSConfig` or `makeItAVM :: NixOSConfig -> VMConfig`, etc.
> > Modelling this properly is still an open problem IMHO.
> 
> I agree. But the way it works now just feels kinda messy to me.

Unfortunately, untangling all of this requires time.

> 
> > NixOS modules can perform spooky interaction at distance, you cannot predict the order of your disks, therefore you cannot have reliable tests (or anything).
> > I am in the process of killing and deprecating APIs, we should rather use attrset-driven APIs.
> > `diskImages."root" = ...` `partitions."vda" = ...`
> 
> I would be happy with whatever that works. I just tried to make a data model that enforces the order of items. While using `virtio` drives in `qemu` we can't specify how to device will be called, it's based on the order, so with ordered items we always know what devices they map to (e.g. first item will be `/dev/vda`). I guess that with attrsets there would be no way to enforce that a given disk should be at `/dev/vda`, it would be random or based on some sorting of keys.

It's not desirable to depend on the ordering of your disks, when you have multiple layers of abstraction, something can insert a disk before you and after you and all of your tests depending on vda, vdb, vdc, vdd, vde needs to be shifted by one disk or more.

Unless you have a compelling case, I never find any use of having *ordering* for disks, you want to give them names and reference them through their names.

> > I'd prefer much more structured things, why not plug disko into filesystems and let it drive the partitioning/mounting correctly for example.
> 
> I have never used `disko`, but it seems like it's able to deal with a lot of different configurations, so if it's somehow possible to use it to set up partitions and filesystems for vm image then it would be awesome. However, I'm afraid that it assumes that the user knows beforehand how the devices are called (viewing them from inside a NixOS installer) and with virtual machines there are no pre-existing devices, they need to be created based on our configuration. And even if declarative management can deal with a lot of situations, there will always be some exceptions. So I think that there should always be a possibility for the user to do things manually his own way. "Simple things should be simple, complex things should be possible".
> 
> > Did you try my PR? If that's enough for you, and you are not interested into it, let's close this issue because it's not actionable anymore IMHO.
> 
> I tried it, but it only boots me to `UEFI Interactive Shell` with `useDefaultPartitionTable = true`. But one way or another, I can't really use the default partition layout, because my target layout is different. And with `useDefaultPartitionTable = false` it's the same story as before.

Can you detail more about your usecase? Because your example code mentioned a GPT partition table and UEFI boot.
Are you trying to test legacy protective MBR partition table or stuff like that?


> I guess we can close this for now. I'm sure someone will pick it up in the future because it's very useful to be able to reproduce your custom system as close to 1:1 as possible in the virtual machine. But it seems that a lot needs to be changed, discussed and agreed upon to make it possible.

I would appreciate any help anyway. :)
