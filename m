From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Mon, 27 Jun 2022 00:03:40 +0000
Message-ID: <172009.rc906890470@nixpkgs.nixlore.dev>
In-Reply-To: <172009.patch.393ebcd5ccb4@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.patch.393ebcd5ccb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r906890470
X-GitHub-Login: Et7f3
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

Do you need to put 22.11 since 22.05 is the default ?
