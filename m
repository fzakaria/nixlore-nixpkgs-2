From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sun, 06 Sep 2020 16:15:59 +0000
Message-ID: <97171.rc484088078@nixpkgs.nixlore.dev>
In-Reply-To: <97171.rc483935487@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev> <97171.rc483935487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#discussion_r484088078
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -41,6 +41,11 @@ let
>        pkgs.zstd
>      ];
>  
> +    defaultPackages = map (pkg: setPrio ((pkg.meta.priority or 5) + 3) pkg)
> +      [ pkgs.rsync
> +        pkgs.strace
> +      ];

@stigtsp thanks for your feedback!
i don't want to cause any inconveniences, but improve the quality of nixos
so i add it again, for now, and continue discussions on how nixos should be designed and used after the release
