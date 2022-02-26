From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Sat, 26 Feb 2022 00:18:08 +0000
Message-ID: <161547.rc815233068@nixpkgs.nixlore.dev>
In-Reply-To: <161547.rc815164735@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.rc815164735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r815233068
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6719,12 +6719,15 @@ with pkgs;
> [...]
>      buildGoModule = buildGo116Module;
>    };
> -  ipfs-cluster = callPackage ../applications/networking/ipfs-cluster {
> +
> +  ipfs-migrator-all-fs-repo-migrations = callPackage ../applications/networking/ipfs-migrator/all-migrations.nix {
>      buildGoModule = buildGo116Module;
>    };
> +  ipfs-migrator-unwrapped = callPackage ../applications/networking/ipfs-migrator/unwrapped.nix { };

> Do you think this might break in the future? How?

When we switch the default to 1.18 in a few weeks. 

> I don't see how having more overrides for using an old go version is more complicated than having fewer.

As it is currently, if it doesn't break when the default is changed to 1.18 it would using of 1.16 and 1.18 or it it does break it will be pinned to use 1.16 and 1.17. Using one version makes it easier when we are trying to update packages and remove old versions of go. 

I can do a PR for the `ipfs-migrator-unwrapped` override, I should probably add comments to the current `ipfs` overrides that were done when I did the 1.17 update.
