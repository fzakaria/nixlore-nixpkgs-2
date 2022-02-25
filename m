From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Fri, 25 Feb 2022 23:40:04 +0000
Message-ID: <161547.rc815222356@nixpkgs.nixlore.dev>
In-Reply-To: <161547.rc815164735@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.rc815164735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r815222356
X-GitHub-Login: Luflosi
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

> Having this use two different versions of `go` [may] work now

Do you think this might break in the future? How?

> it's basically just an unnecessary complication.

I don't see how having more overrides for using an old go version is more complicated than having fewer. But if you think using Go 1.16 for `ipfs-migrator-unwrapped` as well would be an improvement, I can make a PR adding the same override for `ipfs-migrator-unwrapped` as well. Or would adding a comment explaining that `ipfs-migrator-all-fs-repo-migrations` breaks with Go 1.17 be equally good? I don't have as much experience with the conventions for using older versions of compilers.
