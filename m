From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: Change plugdev group to openrazer
Date: Mon, 19 Jul 2021 16:10:35 +0000
Message-ID: <130625.rc672438330@nixpkgs.nixlore.dev>
In-Reply-To: <130625.rc672234986@nixpkgs.nixlore.dev>
References: <130625@nixpkgs.nixlore.dev> <130625.rc672234986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130625#discussion_r672438330
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -49,7 +49,11 @@ in
> [...]
>    options = {
>      hardware.openrazer = {
> -      enable = mkEnableOption "OpenRazer drivers and userspace daemon";
> +      enable = mkEnableOption ''
> +        OpenRazer drivers and userspace daemon.
> +        Any users that wish to make use of the daemon need to be
> +        members of the "plugdev" group.
> +      '';

Indeed, so udev files shipped should use a dedicated group, not plugdev.

```
etc/udev/rules.d/99-razer.rules
31:SUBSYSTEM=="usb|input|hid", GROUP:="plugdev"

bin/razer_mount
57:	/nix/store/937f5738d2frws07ixcpg5ip176pfss1-coreutils-8.32/bin/chgrp -R plugdev /sys/bus/hid/drivers/"$DRIVER"/"$DEVICE_ID"/
```

I reiterate that sentiment, but plugdev is a debianism, that doesn't even match for most use cases, which is why I prefer we create more specific groups instead.

> plugdev: Allows members to mount (only with the options nodev and nosuid, for security reasons) and umount removable devices through pmount. 

https://wiki.debian.org/SystemGroups
