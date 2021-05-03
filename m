From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 03 May 2021 09:40:20 +0000
Message-ID: <119132.rc624980388@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624591427@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624591427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r624980388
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

I checked again the message, and I don't think it applies in the case of mobilizon.

Here is the error message
```
Could not find static manifest at \"/nix/store/njcsj769nkdrydipx1pzj67nazbx0xc8-bonfire-1.0.0/lib/bonfire-0.1.0-alpha.35/priv/static/cache_manifest.json\". Run \"mix phx.digest\" after building your static files or remove the configuration from \"config/prod.exs\"."}
```

I thought it was mandatory to define the cache_manifest location, but it's not. As long as it is not defined in the conf, it's not needed. I remember to have read somewhere that they recommend the digest to know when the content of thee file changes and to invalidate the cache, but again, it doesn't seem mandatory at all.
