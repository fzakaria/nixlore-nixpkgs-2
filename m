From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2modman: fixes
Date: Tue, 12 Sep 2023 05:12:50 +0000
Message-ID: <254668.rc1322396439@nixpkgs.nixlore.dev>
In-Reply-To: <254668.patch.461aa2d82fc8@nixpkgs.nixlore.dev>
References: <254668@nixpkgs.nixlore.dev> <254668.patch.461aa2d82fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254668#discussion_r1322396439
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38427,7 +38427,10 @@ with pkgs;
>  
>    r2mod_cli = callPackage ../games/r2mod_cli { };
>  
> -  r2modman = callPackage ../games/r2modman { };
> +  r2modman = callPackage ../games/r2modman {
> +    # Electron 25 has regressions making applications unusable.
> +    electron = electron_24;

Are you sure it's the jump from electron 24->25 causing the issue? Based on a similar issue with webcord https://github.com/NixOS/nixpkgs/issues/254539 the jump from 25->26 causing it instead. If you can reproduce the issue consistently, can you try with electron 25 instead?
