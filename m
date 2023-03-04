From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] someblocks: init at 1.0.1
Date: Sat, 04 Mar 2023 22:34:06 +0000
Message-ID: <219543.rc1125568196@nixpkgs.nixlore.dev>
In-Reply-To: <219543.patch.2bcbc6732730@nixpkgs.nixlore.dev>
References: <219543@nixpkgs.nixlore.dev> <219543.patch.2bcbc6732730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219543#discussion_r1125568196
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/someblocks/default.nix b/pkgs/applications/misc/someblocks/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  NIX_CFLAGS_COMPILE = [ "-Wno-unused-result" ];
> +
> +  installPhase = ''
> +    make install PREFIX="$out"
> +  '';

I think this would be better expressed by setting `$PREFIX` like this:
```suggestion
installFlags = [ "PREFIX=$(out)" ];
```
because nix already knows to call `make install`.
