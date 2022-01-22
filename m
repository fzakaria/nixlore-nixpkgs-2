From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 19:54:01 +0000
Message-ID: <156113.rc790179023@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790109975@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790109975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790179023
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -0,0 +1,119 @@
> [...]
> +      } // cfg.extraSettings;
> +
> +      preStart = ''
> +        # Generate the secret key used to sign client session tokens.
> +        # Replacing it invalidates the previously established sessions.
> +        if [ ! -f jwt_secret_key ]; then
> +          (umask 077; touch jwt_secret_key)
> +          ${pkgs.openssl}/bin/openssl rand -base64 48 >> jwt_secret_key

Agreed. I implemented your second suggestion. I also removed the dependency over `openssl` for generating the random secret.
