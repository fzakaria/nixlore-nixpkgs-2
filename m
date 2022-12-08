From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Thu, 08 Dec 2022 04:49:19 +0000
Message-ID: <173661.rc1042920092@nixpkgs.nixlore.dev>
In-Reply-To: <173661.rc1042688006@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev> <173661.rc1042688006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#discussion_r1042920092
X-GitHub-Login: Izorkin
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

This parameter is already triggered by default, if I'm not mistaken. I only added `lib.mkForce` and `lib.mkOverride 500` when there were configuration conflicts.
Still need to add it?
