From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladeRF: unbreak the build
Date: Thu, 07 Jan 2021 12:28:53 +0000
Message-ID: <108595.rc553298393@nixpkgs.nixlore.dev>
In-Reply-To: <108595.rc552943630@nixpkgs.nixlore.dev>
References: <108595@nixpkgs.nixlore.dev> <108595.rc552943630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108595#discussion_r553298393
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
> @@ -50,6 +59,11 @@ in stdenv.mkDerivation {
>      "-DBLADERF_GROUP=bladerf"
>    ];
>  
> +  # The default of libbladeRF, -Werror, is meant for development where there is
> +  # control over the compiler, but in nixpkgs we want to update gcc without
> +  # breaking half the packages due to warnings.
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];

I see. Please you or somebody else make the call, I'm not experienced enough with our conventions. :-)
