From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 03 May 2021 11:26:03 +0000
Message-ID: <119132.rc625023189@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624591427@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624591427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r625023189
X-GitHub-Login: minijackson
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

Thanks for the update! I definitely don't remember seeing this message, despite having grepped for digest/manifest. After a little bit more investigation, I can see that the manifest does exist in the release, and that resources does contain the digest in the filename. I'm not sure how it got there, it seems to be done already by the yarn part
