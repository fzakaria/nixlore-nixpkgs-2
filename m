From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Thu, 20 Jan 2022 18:53:43 +0000
Message-ID: <147557.rc789062522@nixpkgs.nixlore.dev>
In-Reply-To: <147557.patch.b2eb5f62a7fd@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.patch.b2eb5f62a7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r789062522
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4897,9 +4898,10 @@ with pkgs;
> [...]
>      electron = electron_13;
>    };
> -  schildichat-desktop-wayland = schildichat-desktop.override {
> -    useWayland = true;
> -  };
> +  schildichat-desktop-wayland = writeScript "schildichat-desktop-wayland" ''
> +    #!/bin/sh
> +    NIXOS_OZONE=1 exec ${schildichat-desktop}/bin/schildichat-desktop "$@"

```suggestion
    NIXOS_OZONE=wayland exec ${schildichat-desktop}/bin/schildichat-desktop "$@"
```
