From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GNOME 40 fixups
Date: Sun, 21 Mar 2021 10:45:29 +0000
Message-ID: <117111.rc598258592@nixpkgs.nixlore.dev>
In-Reply-To: <117111.patch.917ee31e8e7d@nixpkgs.nixlore.dev>
References: <117111@nixpkgs.nixlore.dev> <117111.patch.917ee31e8e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117111#discussion_r598258592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [ meson ninja pkg-config gobject-introspection makeWrapper ];
> -  buildInputs = [ libX11 libXtst libXi ];
> +  buildInputs = [ libX11 libXtst libXi libXext ];

I wonder if this should instead go to `propagatedBuildInputs` of `libXi`. But weirdly, I do not see any propagation in the file: https://github.com/NixOS/nixpkgs/blob/c430ccbb77a263866d2b68e65a74ead595f55a76/pkgs/servers/x11/xorg/default.nix#L909

Maybe add a comment that it is required transitively by `libXi` for now.
