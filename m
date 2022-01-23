From: "ean" <ean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate Add support for plocate
Date: Sun, 23 Jan 2022 10:28:54 +0000
Message-ID: <156185.rc790256449@nixpkgs.nixlore.dev>
In-Reply-To: <156185.rc790210832@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev> <156185.rc790210832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185#discussion_r790256449
X-GitHub-Login: ean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/plocate/default.nix b/pkgs/tools/misc/plocate/default.nix
> @@ -8,20 +9,22 @@
>  , liburing
>  , zstd
>  }:
> -
> -stdenv.mkDerivation rec {
> +let
> +  dbfile = lib.attrByPath [ "locate" "dbfile" ] "/var/cache/locatedb" config;

Not supporting it leads to special cases in other places.
`/var/lib/plocate` needs to be made writable and the updatedb-script needs special casing for not adding `--output` argument. And we should also add a warning in `services.locate.output` is set to match the other warning behavior. 
To me it looks like we either need to complicate the locate service even further, or keep in locate to the plocate package.

I am open to both, but supporting it in the plocate package will isolate the complexity.
