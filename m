From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Wed, 15 Jul 2020 14:42:34 +0000
Message-ID: <90061.rc455106083@nixpkgs.nixlore.dev>
In-Reply-To: <90061.rc454644737@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.rc454644737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r455106083
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchurl
> +, gmp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "spigot-20200101";
> +  src = fetchurl {
> +    url = "https://www.chiark.greenend.org.uk/~sgtatham/spigot/${name}.b1b0b20.tar.gz";

> > This will enable automatic updates.
> 
> In what way are they automatic then?

[nixpkgs-update](https://github.com/ryantm/nixpkgs-update) will [notice](https://repology.org/project/spigot/versions) when some other package repository has a never version of `spigot`. It will then attempt to update the package by essentially search-and-replacing the old version with the new version (and fixing up fixed-output hashes). If that works, it will create a PR.

That only works when the update is as simple as search-and-replace'ing the version though. If more manual steps are needed, it fails.
