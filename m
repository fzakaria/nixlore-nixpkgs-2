From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Thu, 21 Sep 2023 19:10:45 +0000
Message-ID: <250633.rc1333497155@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1333497155
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -1,75 +1,33 @@
> [...]
>  
> +let
> +  base = callPackage ./base.nix { };
> +in
>  stdenv.mkDerivation rec {
> -  pname = "horizon-eda";
> -  version = "2.5.0";
> +  inherit (base) pname version src meta CASROOT;

With this formulation you're not adding yourself as a maintainer. Unless @guserav want to take upon himself the maintainership I'd assume you intended to add yourself?
