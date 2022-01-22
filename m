From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 19:34:09 +0000
Message-ID: <156113.rc790177401@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790108846@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790108846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790177401
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -0,0 +1,119 @@
> [...]
> +      '';
> +
> +      script = ''
> +        if [[ ! -v JWT_SECRET_KEY ]]; then
> +          export JWT_SECRET_KEY=$(cat jwt_secret_key)
> +        fi
> +
> +        ${pkgs.rmfakecloud}/bin/rmfakecloud

I think some users may still prefer to have the package without the SPA (myself included), so imho, the package should eventually include an argument to choose whether the SPA should be compiled. It follows that an option package would probably be useful.
