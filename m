From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Wed, 07 Dec 2022 21:14:04 +0000
Message-ID: <173661.rc1042688006@nixpkgs.nixlore.dev>
In-Reply-To: <173661.patch.309d6a31850c@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev> <173661.patch.309d6a31850c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#discussion_r1042688006
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
> @@ -1,14 +1,17 @@
> [...]
> +    ./installation-cd-base.nix
> +  ];
>  
> -  isoImage.edition = "minimal";
> +  documentation.man.enable = lib.mkOverride 500 true;
>  
> -  fonts.fontconfig.enable = false;
> +  fonts.fontconfig.enable = lib.mkForce false;

Why not have this in `minimal.nix` as well?
