From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Sat, 23 Sep 2023 06:51:24 +0000
Message-ID: <250633.rc1334933186@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1333497410@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1333497410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1334933186
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/module.nix b/pkgs/applications/science/electronics/horizon-eda/module.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +let
> +  base = callPackage ./base.nix { };
> +  mymesa = pkgs.mesa.override {
> +    enableOSMesa = true;
> +  };
> +in
> +stdenv.mkDerivation {

Hmm, I had problems as buildPythonPackage tries to use setuptools. It seems that horizon-eda is pretty uncommon, as it just uses plain Makefiles to build the module. Or maybe I'm holding it wrong?
