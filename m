From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Wed, 28 Jul 2021 11:07:01 +0000
Message-ID: <131271.rc678200457@nixpkgs.nixlore.dev>
In-Reply-To: <131271.rc678054733@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.rc678054733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r678200457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
> @@ -1,13 +1,11 @@
> [...]
> +, xclip
>  , useGeoIP ? false # Require /var/lib/geoip-databases/GeoIP.dat
>  }:
>  let
>    wrapperPath = with lib; makeBinPath (
> -    optional x11Support xclip ++
> -    optional stdenv.isDarwin pbcopy
> +    optional x11Support xclip

Then this is correct. If someone has overwriten this, the person needs to update their overlay.
