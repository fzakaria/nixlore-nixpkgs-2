From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Plasma 5.27
Date: Sat, 21 Jan 2023 15:47:52 +0000
Message-ID: <211767.rc1083303819@nixpkgs.nixlore.dev>
In-Reply-To: <211767.patch.8474716356e4@nixpkgs.nixlore.dev>
References: <211767@nixpkgs.nixlore.dev> <211767.patch.8474716356e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211767#discussion_r1083303819
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -387,7 +387,8 @@ in
>          ++ lib.optional config.services.colord.enable pkgs.colord-kde
>          ++ lib.optional config.services.hardware.bolt.enable pkgs.plasma5Packages.plasma-thunderbolt
>          ++ lib.optionals config.services.samba.enable [ kdenetwork-filesharing pkgs.samba ]
> -        ++ lib.optional config.services.xserver.wacom.enable pkgs.wacomtablet;
> +        ++ lib.optional config.services.xserver.wacom.enable pkgs.wacomtablet
> +        ++ lib.optional config.services.flatpak.enable pkgs.flatpak-kcm;

`flatpak-kcm` isn't in the root pkgs

```suggestion
        ++ lib.optional config.services.flatpak.enable pkgs.plasma5Packages.flatpak-kcm;
```
