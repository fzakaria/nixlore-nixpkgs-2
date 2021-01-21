From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/libinput: change mouse device defaults
Date: Thu, 21 Jan 2021 18:41:13 +0000
Message-ID: <110350.rc562112983@nixpkgs.nixlore.dev>
In-Reply-To: <110350.patch.bf52524cad44@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev> <110350.patch.bf52524cad44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350#discussion_r562112983
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -144,17 +151,19 @@ let cfg = config.services.xserver.libinput;
> [...]
>        };
>  
>        tappingDragLock = mkOption {
> -        type = types.bool;
> -        default = true;
> +        type = types.nullOr types.bool;
> +        default = mkDefaultForDevice deviceType { mouse = null; touchpad = true; };
> +        visible = mkDefaultForDevice deviceType { };

Hiding this since this settings seems only to make sense for `touchpads`. Allowing `null` values so it doesn't show in mouse configuration.
