From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Wed, 28 Jul 2021 10:56:29 +0000
Message-ID: <131271.rc678194044@nixpkgs.nixlore.dev>
In-Reply-To: <131271.rc678054733@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.rc678054733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r678194044
X-GitHub-Login: infinisil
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

Hmm, so it could be that someone might have overridden this package to pass a valid `pbcopy` derivation. Because there's no `pbcopy` in nixpkgs itself. I do know that macOS has a `pbcopy` binary in its PATH by default though.
