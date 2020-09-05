From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sat, 05 Sep 2020 14:30:21 +0000
Message-ID: <97171.rc483956189@nixpkgs.nixlore.dev>
In-Reply-To: <97171.rc483935487@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev> <97171.rc483935487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#discussion_r483956189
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

I don't think perl is a commonly used tool. Who needs it can install it, like any other language or better set explicit dependencies in scripts. Like documented in the changelog.
When it would break NixOS in any major way, we would have seen it on unstable by now.

I guess it was there in the first place, because it happened to be used to create NixOS, not an active design decision that NixOS should come with perl.

When we would have perl there, we must discuss to add python too. I think it's more popular now and present in most distros by default. But it's not best practice to install libraries on NixOS globally.

Maybe the changelog entry should be under "B.1.3. Backward Incompatibilities"? done
