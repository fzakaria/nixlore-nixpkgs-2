From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-2048: init at 3.38.2
Date: Thu, 27 Jan 2022 14:03:18 +0000
Message-ID: <156978.rc793635313@nixpkgs.nixlore.dev>
In-Reply-To: <156978.rc793566567@nixpkgs.nixlore.dev>
References: <156978@nixpkgs.nixlore.dev> <156978.rc793566567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156978#discussion_r793635313
X-GitHub-Login: bobby285271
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

... or just use `${lib.versions.majorMinor version}`

```suggestion
    url = "mirror://gnome/sources/gnome-2048/${lib.versions.majorMinor version}/gnome-2048-${version}.tar.xz";
```
