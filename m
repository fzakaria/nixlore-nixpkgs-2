From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 19:53:00 +0000
Message-ID: <156113.rc790178968@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790108846@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790108846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790178968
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

Okay, I added a `package` option, since this does not cost anything.
