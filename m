From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Thu, 06 Oct 2022 23:20:32 +0000
Message-ID: <192548.rc989552690@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r989552690
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -104,34 +118,33 @@ stdenv.mkDerivation rec {
> [...]
> -    "install-headers"
> -  ];
> -
> -  # full `make install` is not yet implemented, just for libgap and headers
>    postInstall = ''
>      # Install config.h, which is not currently handled by `make install-headers`
> -    cp gen/config.h "$out/include/gap"
> +    cp build/config.h "$out/include/gap"

Please do not install config.h, it is not meant to be installed anymore.
