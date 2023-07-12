From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circus: 0.16.1 -> 0.18.0; reintroduce as python-modules
Date: Wed, 12 Jul 2023 10:34:29 +0000
Message-ID: <243040.rc1260973223@nixpkgs.nixlore.dev>
In-Reply-To: <243040.patch.bd29b12fa29d@nixpkgs.nixlore.dev>
References: <243040@nixpkgs.nixlore.dev> <243040.patch.bd29b12fa29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243040#discussion_r1260973223
X-GitHub-Login: kirillrdy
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

no need to change: but maybe someone can clarify why not `python3Packages.toPythonApplication circus`
