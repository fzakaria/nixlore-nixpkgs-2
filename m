From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.mkDerivation Support creating overlay style overridable recursive attribute sets
Date: Wed, 04 May 2022 14:41:28 +0000
Message-ID: <171535.rc864922981@nixpkgs.nixlore.dev>
In-Reply-To: <171535.rc864899983@nixpkgs.nixlore.dev>
References: <171535@nixpkgs.nixlore.dev> <171535.rc864899983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171535#discussion_r864922981
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
> @@ -1,17 +1,6 @@
> [...]
> -
> -  };
> -in
> -
> -mkDerivation (args // args_)
> +finalAttrs: (mkDerivation finalAttrs).overrideAttrs(super: {
> +  nativeBuildInputs = (super.nativeBuildInputs or [ ]) ++ [ wrapQtAppsHook ];
> +})

Fixed.
