From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Wed, 18 Oct 2023 09:42:27 +0000
Message-ID: <250633.rc1363574475@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1362748831@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1362748831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1363574475
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -1,75 +1,38 @@
> [...]
>  
> +let
> +  base = callPackage ./base.nix { };
> +in
>  stdenv.mkDerivation rec {
> -  pname = "horizon-eda";
> -  version = "2.5.0";
> +  inherit (base) pname version src meta CASROOT;

I did that in the first place but @pbsds and I discovered that building the binary together with the python package is a huge overhead in terms of build time. That's the reason for the split.

Aside from that a single file becomes hard to read because of the required dependencies vary significantly based on whether the binary or the python module is built.

Or do you think we should go the route with the crowded file?
