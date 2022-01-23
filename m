From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate Add support for plocate
Date: Sun, 23 Jan 2022 03:28:10 +0000
Message-ID: <156185.rc790210832@nixpkgs.nixlore.dev>
In-Reply-To: <156185.patch.3c02d58b202a@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev> <156185.patch.3c02d58b202a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185#discussion_r790210832
X-GitHub-Login: SuperSandro2000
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

I wouldn't mind if we didn't support this. It would make things a bit easier.
