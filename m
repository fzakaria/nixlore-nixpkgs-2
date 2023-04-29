From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use custom filesystems inside a virtual machine with bootloader?
Date: Sat, 29 Apr 2023 18:24:57 +0000
Message-ID: <228572.c1528845098@nixpkgs.nixlore.dev>
In-Reply-To: <228572@nixpkgs.nixlore.dev>
References: <228572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228572#issuecomment-1528845098
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a lot to unpack in your message, apologies if I don't answer everything.

Firstly, I don't use flakes, and they are experimental, so your top-level API is really specific to nixosSystems I believe, so I think you'd have to report this separately to get it this way.

> Virtual machine configuration is not a part of the system configuration, it's on another layer.

This is complicated, do we want to have `makeItAVM :: NixOSConfig -> NixOSConfig` or `makeItAVM :: NixOSConfig -> VMConfig`, etc.

Modelling this properly is still an open problem IMHO.

> `diskImages`, `hostDrives`

The first two are list-driven APIs, it's unfortunately a bad idea IME.

NixOS modules can perform spooky interaction at distance, you cannot predict the order of your disks, therefore you cannot have reliable tests (or anything).

I am in the process of killing and deprecating APIs, we should rather use attrset-driven APIs.

`diskImages."root" = ...`
`partitions."vda" = ...`

Look at how https://github.com/nix-community/disko works for example.

> `filesystemsSetup`

Ideally, we should avoid string-driven API because they do not carry any structured information so that internal libraries can use them to do smart things.

I'd prefer much more structured things, why not plug disko into filesystems and let it drive the partitioning/mounting correctly for example.

> For now, I just dropped the bootloader and started to use vmVariant instead of vmVariantWithBootLoader. The system boots directly and I can set up the partitions and filesystems in initrd. Can't test the bootloader this way, but it's not that much of a loss for me.

Did you try my PR? If that's enough for you, and you are not interested into it, let's close this issue because it's not actionable anymore IMHO.
