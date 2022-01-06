From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 20:56:55 +0000
Message-ID: <152055.rc779860188@nixpkgs.nixlore.dev>
In-Reply-To: <152055.rc779483565@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.rc779483565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r779860188
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30042,6 +30042,10 @@ with pkgs;
>  
>    sumokoin = callPackage ../applications/blockchains/sumokoin { boost = boost165; };
>  
> +  solana = callPackage ../applications/blockchains/solana {

> I was wondering if perhaps we should also add the mainnet which is on a different version. I thought about starting with testnet so I could test it, then later on adding mainnet when I was confident that all is running as expected.

Yeah this is a bit messy, because upstream releases just have a version number and sometimes they say “recommended for mainnet” and sometimes they say “this is a testnet release not reccommended for mainnet-beta”. It looks like they follow the release train model, where currently for example 1.8.x is recommended for mainnet, and 1.9.x for testnet, and at some point 1.9.y will become recommended for mainnet. So maybe we should offer the latest patch version of the latest testnet and mainnet release side by side? `solana18` and `solana19`, just like we have `python38` and `python39`? And then we can have a `solana` alias for the mainnet one.
