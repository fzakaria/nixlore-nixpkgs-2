From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Tue, 28 Jun 2022 19:42:18 +0000
Message-ID: <173661.rc908876792@nixpkgs.nixlore.dev>
In-Reply-To: <173661.rc908254036@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev> <173661.rc908254036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#discussion_r908876792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
> @@ -1,14 +1,17 @@
> [...]
> -    ];
> +  imports = [
> +    ../../profiles/minimal.nix
> +    ./installation-cd-base.nix
> +  ];
>  
> -  isoImage.edition = "minimal";
> +  documentation.man.enable = lib.mkOverride 500 true;

~~Aren't we importing that file? Then we don't need to repeat that.~~

Hmmm, maybe we should do it like this.
