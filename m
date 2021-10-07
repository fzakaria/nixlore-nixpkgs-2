From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: support cross-compilation
Date: Thu, 07 Oct 2021 18:54:35 +0000
Message-ID: <140873.rc724449034@nixpkgs.nixlore.dev>
In-Reply-To: <140873.patch.c5fb35d838e3@nixpkgs.nixlore.dev>
References: <140873@nixpkgs.nixlore.dev> <140873.patch.c5fb35d838e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140873#discussion_r724449034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcanberra/default.nix b/pkgs/development/libraries/libcanberra/default.nix
> @@ -13,9 +13,11 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [ pkg-config libtool ];
> +  strictDeps = true;
> +  nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      libpulseaudio libvorbis
> +    libtool

Why is this not required in nativeBuildInputs?
