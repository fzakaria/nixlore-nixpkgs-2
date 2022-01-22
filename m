From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 06:09:39 +0000
Message-ID: <156113.rc790108846@nixpkgs.nixlore.dev>
In-Reply-To: <156113.patch.187f9cc6f627@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.patch.187f9cc6f627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790108846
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

I think the package used by the module should be an overridable option: The package proposed here does not include the user SPA (which is fine), but shall users of this module want to build it with the app, they should be able to write such derivation and have this module use it.
