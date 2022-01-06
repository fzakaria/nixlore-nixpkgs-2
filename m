From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 11:30:56 +0000
Message-ID: <152055.rc779483565@nixpkgs.nixlore.dev>
In-Reply-To: <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r779483565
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

Should we call just the `solana` binary the “solana” package? I would expect “solana” to provide everything that the upstream installer does (`solana`, but also `solana-keygen`, `solana-validator`, `solana-test-validator`, `spl-token`, `cargo-build-bpf`, etc.)

But I suppose we can start with just the `solana` binary, and maybe even many of the others as well, and then add the remaining things once we figure out how to do that?
