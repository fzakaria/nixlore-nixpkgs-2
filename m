From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 24 Oct 2021 14:12:34 +0000
Message-ID: <133537.rc735124917@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r735124917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db/default.nix b/pkgs/misc/cups/drivers/foomatic-db/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  ];
> +
> +  # compress ppd files
> +  postFixup = ''
> +    echo 'compressing ppd files'
> +    # something sets GZIP which makes gzip print warnings
> +    find -H "${placeholder "out"}/share/cups/model/foomatic-db" -type f -iname '*.ppd' -print0  \
> +      | GZIP= xargs -0r -n 64 -P "$NIX_BUILD_CORES" gzip -9n

https://github.com/NixOS/nixpkgs/blob/ef0b6f56d0b43caaebb85100f002581582a52c69/pkgs/tools/compression/gzip/default.nix#L41
