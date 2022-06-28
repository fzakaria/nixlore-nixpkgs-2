From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Tue, 28 Jun 2022 04:17:43 +0000
Message-ID: <172009.rc908013868@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc906890470@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc906890470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r908013868
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
> @@ -121,6 +120,15 @@ in
> [...]
>      ];
>  
> +    services.mongodb.package =
> +     # Note: when changing the default, make it conditional on
> +     # ‘system.stateVersion’ to maintain compatibility with existing
> +     # systems!
> +     # Remember to change the default version at pkgs/top-level/all-packages.nix too between NixOS versions
> +     mkDefault (if versionAtLeast config.system.stateVersion "22.05" then pkgs.mongodb-5_0

Indeed, since we missed 22.05 release, tihs should be 22.11.

Since I only with a laptop now, I will delay a bit any change for now but I may give a look at weekend.
