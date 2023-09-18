From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Mon, 18 Sep 2023 20:42:47 +0000
Message-ID: <250633.rc1329258089@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1320868230@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1320868230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1329258089
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -45,14 +48,36 @@ stdenv.mkDerivation rec {
> [...]
> +  postInstall = lib.optionalString (pythonSupport) ''
> +    mkdir -p $out/${python3Packages.python.sitePackages}
> +    cp build/horizon.so $out/${python3Packages.python.sitePackages}
> +  '';
> +
> +  pythonImportsCheck = lib.optionals (pythonSupport) [
> +    "horizon"
>    ];

I tried that, but import wasn't possible. Maybe my `installPhase` is too hacky?
