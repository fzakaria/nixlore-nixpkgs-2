From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Fri, 25 Feb 2022 21:37:03 +0000
Message-ID: <161547.rc815170924@nixpkgs.nixlore.dev>
In-Reply-To: <161547.rc815164735@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.rc815164735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r815170924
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

Yes, `ipfs-migrator-unwrapped` works fine with the latest Go version but at least some, maybe all of the individual migrations in `ipfs-migrator-all-fs-repo-migrations` break with Go 1.17.
They all use the same `src`. Technically, it might be more correct to let fs-repo-migrations and each migration fetch its own source from a tag like https://github.com/ipfs/fs-repo-migrations/releases/tag/fs-repo-11-to-12%2Fv1.0.2 but since every tag contains the entire source code and I don't expect a the code of an individual migration to be changed without it getting a new tag, I just use the latest tag. That way we don't waste a bunch of resources fetching, unpacking and storing basically the same thing 13 times.
