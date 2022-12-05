From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add input and network service configs
Date: Mon, 05 Dec 2022 17:24:31 +0000
Message-ID: <204653.rc1039879842@nixpkgs.nixlore.dev>
In-Reply-To: <204653.patch.1d61d168a6fe@nixpkgs.nixlore.dev>
References: <204653@nixpkgs.nixlore.dev> <204653.patch.1d61d168a6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204653#discussion_r1039879842
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -86,6 +109,10 @@ in
>      environment.systemPackages = [ package ]
>        ++ optional cfg.hsphfpd.enable pkgs.hsphfpd;
>  
> +    environment.etc."bluetooth/input.conf".source =
> +      cfgFmt.generate "input.conf" (recursiveUpdate defaults cfg.input);
> +    environment.etc."bluetooth/network.conf".source =
> +      cfgFmt.generate "network.conf" (recursiveUpdate defaults cfg.network);

According to #204418 this won't work

> BlueZ loads input.conf from a hardcoded path

We need a symlink in the package, like the one for main.conf
