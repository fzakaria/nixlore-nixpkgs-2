From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Fri, 25 Feb 2022 21:42:17 +0000
Message-ID: <161547.rc815173495@nixpkgs.nixlore.dev>
In-Reply-To: <161547.rc815164735@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.rc815164735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r815173495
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

I agree, I probably should have added a code comment explaining that the migrations are broken with Go 1.17.
Since fs-repo-migrations itself works fine with the new Go version, why keep it pinned at the old version as well?
