From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Mon, 18 Sep 2023 20:44:07 +0000
Message-ID: <250633.rc1329259133@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1320866889@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1320866889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1329259133
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -45,14 +48,36 @@ stdenv.mkDerivation rec {
> [...]
>      wrapGAppsHook
> +  ] ++ lib.optionals (!pythonSupport) [
> +    python3
> +  ];
> +
> +  postBuild = lib.optionalString (pythonSupport) ''
> +    make -j$NIX_BUILD_CORES pymodule
> +  '';

I split the native package and the python module. Dunno if this is the right way to do it, but the native application isn't built anymore if just the python module is required.
