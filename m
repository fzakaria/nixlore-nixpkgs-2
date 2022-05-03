From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Tue, 03 May 2022 19:59:54 +0000
Message-ID: <170460.rc864159473@nixpkgs.nixlore.dev>
In-Reply-To: <170460.rc863229261@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev> <170460.rc863229261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#discussion_r864159473
X-GitHub-Login: Izorkin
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
> +  documentation.man.enable = lib.mkForce true;

Replaced to `lib.mkOverride 500`
