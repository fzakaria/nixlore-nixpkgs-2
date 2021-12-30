From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 10:38:32 +0000
Message-ID: <152626.rc776668447@nixpkgs.nixlore.dev>
In-Reply-To: <152626.patch.fa98fa2fbd68@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.patch.fa98fa2fbd68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776668447
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22076,7 +22076,10 @@ with pkgs;
>  
>    cpustat = callPackage ../os-specific/linux/cpustat { };
>  
> -  cockroachdb = callPackage ../servers/sql/cockroachdb { };
> +  inherit (import ../servers/sql/cockroachdb pkgs)
> +    cockroachdb_20_2 cockroachdb_21_1 cockroachdb_21_2;
> +
> +  cockroachdb = cockroachdb_21_2;

This is going a bit quick. Previously, the version was 20.1. Now we're deleting 20.1. and jumping 4 major versions. Can we maybe instead keep 20.1 at least for a few months, mark it as deprecated by adding `cockroachdb_20_1` to `pkgs/top-level/aliases.nix` in the right place? We can bump the default `cockroachdb` to 20.2, and then bump the default version once with every nixpkgs LTS or so, until we're roughly in sync again.

Just saying because otherwise this is a possibly breaking change that comes unannounced.
