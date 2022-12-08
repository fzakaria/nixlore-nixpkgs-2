From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Thu, 08 Dec 2022 08:57:00 +0000
Message-ID: <173661.rc1043085307@nixpkgs.nixlore.dev>
In-Reply-To: <173661.rc1042688006@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev> <173661.rc1042688006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#discussion_r1043085307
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

You're right, it's implied by `noXlibs`. I don't think there's a conflict though, feel free to remove it.
