From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 02 May 2021 01:16:53 +0000
Message-ID: <119132.rc624591427@nixpkgs.nixlore.dev>
In-Reply-To: <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r624591427
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  preBuild = ''
> +    # Else, the ex_cldr package will try to download locales at build time
> +    cp -a ${cldrLocales}/* $MIX_DEPS_PATH/ex_cldr/priv/cldr/locales/
> +
> +    # Install the compiled js part
> +    cp -a "${js}/libexec/mobilizon/deps/priv/static" ./priv

Just noticed, it seems you're not running mix phx.digest anywhere.
It's not mandatory of course, but usually the release complains if it can't find the digest.
