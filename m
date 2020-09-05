From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sat, 05 Sep 2020 10:08:25 +0000
Message-ID: <97171.rc483935487@nixpkgs.nixlore.dev>
In-Reply-To: <97171.patch.74b3d66baf2f@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev> <97171.patch.74b3d66baf2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#discussion_r483935487
X-GitHub-Login: Ma27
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

Why didn't you re-add perl for now?
