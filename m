From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Thu, 06 Oct 2022 12:38:51 +0000
Message-ID: <194749.rc988996589@nixpkgs.nixlore.dev>
In-Reply-To: <194749.patch.b5fe77f55911@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.patch.b5fe77f55911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r988996589
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33779,6 +33779,11 @@ with pkgs;
>    minetestclient = minetestclient_5;
>    minetestserver = minetestserver_5;
>  
> +  minetestPackages = dontRecurseIntoAttrs (import ../games/minetest/packages {
> +    callPackage = newScope minetestPackages;
> +  });
> +  minetestWithPackages = callPackage ../games/minetest/minetest-with-packages.nix { };
> +

What is the convention for `*withPackages` attribute paths? Should it stay at top level? inside `minetestPackages`? inside `minetest`?
