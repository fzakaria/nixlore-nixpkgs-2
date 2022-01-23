From: "ean" <ean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate Add support for plocate
Date: Sun, 23 Jan 2022 11:46:18 +0000
Message-ID: <156185.rc790264916@nixpkgs.nixlore.dev>
In-Reply-To: <156185.rc790210832@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev> <156185.rc790210832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185#discussion_r790264916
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

I fixed up the patch somewhat and got it upstreamed, it will be part of the next plocate release.
That should reduce the complexity enough for this to be OK I think.
@SuperSandro2000
