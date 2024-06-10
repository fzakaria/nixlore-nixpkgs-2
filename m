From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Mon, 10 Jun 2024 16:25:08 +0000
Message-ID: <258058.rc1633522907@nixpkgs.nixlore.dev>
In-Reply-To: <258058.rc1633393954@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev> <258058.rc1633393954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#discussion_r1633522907
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -174,7 +174,9 @@ in
>          };
>        };
>  
> -      package = mkPackageOption pkgs "transmission" {};
> +      package = mkPackageOption pkgs "transmission_3" {
> +        example = "pkgs.transmission_4";
> +      };

> The documentation will make more sense with:

Thanks! Using a `default` seems weird to me, and I get the desired result with a single item instead:

![image](https://github.com/NixOS/nixpkgs/assets/10998835/799f9a20-f930-471e-9a9c-1280299c4b29)
