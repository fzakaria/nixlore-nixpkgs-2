From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vengi-tools: 0.0.25 -> 0.0.26
Date: Wed, 16 Aug 2023 16:19:07 +0000
Message-ID: <249381.rc1296152269@nixpkgs.nixlore.dev>
In-Reply-To: <249381.patch.b5fdf7956729@nixpkgs.nixlore.dev>
References: <249381@nixpkgs.nixlore.dev> <249381.patch.b5fdf7956729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249381#discussion_r1296152269
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
> @@ -58,9 +58,15 @@ stdenv.mkDerivation rec {
>      #postgresql
>      #libpqxx
>      #mosquitto
> -  ] ++ lib.optional stdenv.isLinux wayland-protocols
> -    ++ lib.optionals stdenv.isDarwin [ Carbon CoreServices OpenCL ]
> -    ++ lib.optional (!stdenv.isDarwin) opencl-headers;
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland-protocols

@drupol why did you change `optional` to single-element `optionals`?
