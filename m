From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libinput: separate settings by mouse/touchpad
Date: Wed, 13 Jan 2021 12:53:51 +0000
Message-ID: <108909.rc556498340@nixpkgs.nixlore.dev>
In-Reply-To: <108909.rc556311830@nixpkgs.nixlore.dev>
References: <108909@nixpkgs.nixlore.dev> <108909.rc556311830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108909#discussion_r556498340
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -185,14 +180,63 @@ in {
> [...]
>        };
> -
>      };
> 
> +    mkX11ConfigForDevice = deviceType: matchIs: ''
> +        Identifier "libinput ${deviceType} configuration"
> +        MatchDriver "libinput"
> +        MatchIs${matchIs} "${xorgBool true}"

Well, my reasoning to use the function is because X.org has many ways to set something to true (I think 1 and yes also works). So if someone wants to changes this later for some reason they will only change one place (`xorgBool`).
