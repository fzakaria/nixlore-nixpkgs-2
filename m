From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sun, 06 Sep 2020 16:06:57 +0000
Message-ID: <97171.rc484087160@nixpkgs.nixlore.dev>
In-Reply-To: <97171.rc483935487@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev> <97171.rc483935487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#discussion_r484087160
X-GitHub-Login: stigtsp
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

@davidak `perl` is widely used in shell scripts, and is in most Linux distributions base package set. I do not think removing it from `systemPackages` so close to 20.09 is a good idea.
