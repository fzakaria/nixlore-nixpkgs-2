From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sat, 21 Aug 2021 10:51:43 +0000
Message-ID: <133537.rc693339409@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r693339409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db/default.nix b/pkgs/misc/cups/drivers/foomatic-db/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  preConfigure = ''
> +    mkdir -vp "${placeholder "out"}/share/foomatic/db/source"
> +    ./make_configure
> +  '';
> +
> +  # don't let the intaller gzip ppd files as we would
> +  # have to unzip them later in order to patch them
> +  configureFlags = [ ''--disable-gzip-ppds'' ];

```suggestion
  configureFlags = [ "--disable-gzip-ppds" ];
```
