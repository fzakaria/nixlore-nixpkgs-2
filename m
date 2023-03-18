From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 09:57:38 +0000
Message-ID: <221229.rc1140980393@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1140980393
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,265 @@
> [...]
> -      "https://apps.ankiweb.net/downloads/current/${pname}-${version}-source.tgz"
> -      # "https://apps.ankiweb.net/downloads/current/${name}-source.tgz"
> -      # "http://ankisrs.net/download/mirror/${name}.tgz"
> -      # "http://ankisrs.net/download/mirror/archive/${name}.tgz"
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}-rust-deps";

Nit: `name` is optional, and `fetchCargoTarball` will add suffix `-vendor.tar.gz` to the argument `name`. I guess `name = pname;` should be enough. Omitting it is also fine.
