From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 19:08:05 +0000
Message-ID: <156113.rc790175201@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790108846@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790108846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790175201
X-GitHub-Login: pacien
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

The `rmfakecloud` package should eventually be completed to include the web UI as well. I do not think that there is any reason to propose different variants of the package, so I do not think that a `package` option in the module would be useful.
