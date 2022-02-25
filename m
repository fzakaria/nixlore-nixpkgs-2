From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Fri, 25 Feb 2022 21:36:42 +0000
Message-ID: <161547.rc815170733@nixpkgs.nixlore.dev>
In-Reply-To: <161547.rc815164735@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.rc815164735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r815170733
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

> Go 1.17 breaks the migrations, so use Go 1.16 instead

A code comment or just pinning both would have been better ...
