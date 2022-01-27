From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-2048: init at 3.38.2
Date: Thu, 27 Jan 2022 12:42:18 +0000
Message-ID: <156978.rc793566567@nixpkgs.nixlore.dev>
In-Reply-To: <156978.patch.617d557d3bdd@nixpkgs.nixlore.dev>
References: <156978@nixpkgs.nixlore.dev> <156978.patch.617d557d3bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156978#discussion_r793566567
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/games/gnome-2048/default.nix b/pkgs/desktops/gnome/games/gnome-2048/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-twenty-forty-eight";
> +  version = "3.38.2";
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/gnome-2048/${lib.versions.major version}/gnome-2048-${version}.tar.xz";

As it is right now it fails to fetch the package from the server... it should be:
`url = "mirror://gnome/sources/gnome-2048/${lib.versions.major version}.${lib.versions.minor version}/gnome-2048-${version}.tar.xz";`
