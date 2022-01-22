From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 06:25:44 +0000
Message-ID: <156113.rc790109975@nixpkgs.nixlore.dev>
In-Reply-To: <156113.patch.187f9cc6f627@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.patch.187f9cc6f627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790109975
X-GitHub-Login: roosemberth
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

I'm a bit troubled by this since `JWT_SECRET_KEY` may have been defined in the environment file, thus making this code not only rather unuseful but also confusing by creating an unused secret.

Moreover, the extra dependency on openssl pushes an additional 90MB to the closure (it could be argued that openssl may already be in the system, but I'm still reticent to add it here).

I see two acceptable solutions:

- Add an option `autoCreateJwtSecret`, defaults to true and informs the user that if such secret does not exist and is not defined in the envvars, it shall be created. If set to false, don't bring openssl into the closure but merely assert that either the file exists or the envvar is defined.
- Check whether the envvar is defined before creating the secret. I'm not sure whether preStart has access to the environment (my guess it that it does).
