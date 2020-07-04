From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Sat, 04 Jul 2020 11:23:41 +0000
Message-ID: <92122.rc449764813@nixpkgs.nixlore.dev>
In-Reply-To: <92122.rc449730791@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev> <92122.rc449730791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#discussion_r449764813
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -478,7 +493,27 @@ in
> [...]
> +    #   Their order makes them appear as devices `a`, `b`, etc.
> +    # * `fileSystems."/boot"` is adjusted to be on device `b`.
> +
> +    # If `useBootLoader`, GRUB goes to the second disk, see
> +    # note [Disk layout with `useBootLoader`].
> +    boot.loader.grub.device = mkVMOverride (
> +      if cfg.useBootLoader
> +        then driveDeviceName 1 # second disk

@chkno Personally I think 0-based indices are also fine; I'd put this comment in anyway, to align with the `GRUB goes to the second disk` comment further up, so that it's really clear that this is where that's done.
