From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i3: add updateSessionEnvironment option
Date: Mon, 17 Jul 2023 17:08:07 +0000
Message-ID: <243834.rc1265661583@nixpkgs.nixlore.dev>
In-Reply-To: <243834.patch.d47bb3261f54@nixpkgs.nixlore.dev>
References: <243834@nixpkgs.nixlore.dev> <243834.patch.d47bb3261f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243834#discussion_r1265661583
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
> @@ -4,6 +4,10 @@ with lib;
>  
>  let
>    cfg = config.services.xserver.windowManager.i3;
> +  updateSessionEnvironmentScript = ''
> +    systemctl --user import-environment PATH DISPLAY XAUTHORITY DESKTOP_SESSION XDG_CONFIG_DIRS XDG_DATA_DIRS XDG_RUNTIME_DIR XDG_SESSION_ID XDG_CONFIG_DIRS || true

`XDG_CONFIG_DIRS` is duplicated

According to `man dbus-update-activation-environment`, should we add `DBUS_SESSION_BUS_ADDRESS` to the systemd command?

```
Variables that are special to dbus-daemon or systemd may be set, but their values will be overridden when a service is started. For instance, it is not useful
to add DBUS_SESSION_BUS_ADDRESS to dbus-daemon's activation environment, although it might still be useful to add it to systemd's activation environment.
```

Thanks
