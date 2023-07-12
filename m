From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circus: 0.16.1 -> 0.18.0; reintroduce as python-modules
Date: Wed, 12 Jul 2023 11:00:28 +0000
Message-ID: <243040.rc1261001441@nixpkgs.nixlore.dev>
In-Reply-To: <243040.rc1260973223@nixpkgs.nixlore.dev>
References: <243040@nixpkgs.nixlore.dev> <243040.rc1260973223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243040#discussion_r1261001441
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6485,7 +6485,7 @@ with pkgs;
>  
>    circleci-cli = callPackage ../development/tools/misc/circleci-cli { };
>  
> -  circus = callPackage ../tools/networking/circus { };
> +  circus = with python3Packages; toPythonApplication circus;

Thanks for reviewing this PR.
Without the `with` statement, it should be `python3Packages.toPythonApplication python3Packages.circus`.
