From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 24 Oct 2021 19:29:20 +0000
Message-ID: <133537.rc735160266@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc735124917@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc735124917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r735160266
X-GitHub-Login: Yarny0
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

Aha, thanks for pointing that out!  The discussion in the corresponding issue https://github.com/NixOS/nixpkgs/issues/86348 even discusses the problem of `gzip`'s warnings.
Given that this is an intentional setting, I removed my `$GZIP` override.
