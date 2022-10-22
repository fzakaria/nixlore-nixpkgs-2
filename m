From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Sat, 22 Oct 2022 20:36:15 +0000
Message-ID: <196817.rc1002575311@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1001940820@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1001940820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1002575311
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27163,9 +27163,7 @@ with pkgs;
>  
>    bonzomatic = callPackage ../applications/editors/bonzomatic { };
>  
> -  bottles = callPackage ../applications/misc/bottles {
> -    wine = wineWowPackages.minimal;

Would it be better to also change its name (for example, from `wine` to something like `winePackage`)?
So that there is no "name conflict", and instead of needing to override it from `all-packages.nix` we can simply have `winePackage ? null`.
