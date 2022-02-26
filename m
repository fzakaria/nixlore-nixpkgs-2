From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Sat, 26 Feb 2022 10:41:53 +0000
Message-ID: <161547.rc815297164@nixpkgs.nixlore.dev>
In-Reply-To: <161547.rc815164735@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.rc815164735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r815297164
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

Sure, feel free to do the PR. Though I doubt fs-repo-migrations is actually going to break with a new Go version. It's literally just two files with less than 300 lines of code total: https://github.com/ipfs/fs-repo-migrations/tree/master/fs-repo-migrations. Not much that can go wrong there I think.
Actually `ipfs` itself seems to work fine with Go 1.17, so you can either remove the override there or pin it to Go 1.17.
