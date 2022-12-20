From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 20 Dec 2022 08:49:27 +0000
Message-ID: <203641.rc1053052924@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1053052924
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -17,7 +17,7 @@
>    # either "efi" or "hybrid"
>    # This will be undersized slightly, as this is actually the offset of
>    # the end of the partition. Generally it will be 1MiB smaller.
> -  bootSize ? "256MiB"
> +  bootSize ? "256M"

In https://github.com/NixOS/nixpkgs/pull/203641/commits/2900974e7604b57ff332e2401f7f32cde8303611 you are not just changing documentation but also revert `

```diff
- bootSize ? "256MiB"
+ bootSize ? "256M"
```

This should be in https://github.com/NixOS/nixpkgs/pull/203641/commits/5380f26a8b806b3ac80769b3e3094812e76e97bb
