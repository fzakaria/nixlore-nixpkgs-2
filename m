From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add input and network service configs
Date: Tue, 06 Dec 2022 08:35:52 +0000
Message-ID: <204653.rc1040652382@nixpkgs.nixlore.dev>
In-Reply-To: <204653.rc1039879842@nixpkgs.nixlore.dev>
References: <204653@nixpkgs.nixlore.dev> <204653.rc1039879842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204653#discussion_r1040652382
X-GitHub-Login: ymatsiuk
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

Thanks for checking 👍🏻 I updated the package and since it requires rebuild rebased onto staging.
