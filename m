From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 00:00:09 +0000
Message-ID: <97256.rc484001824@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.4da4af45f718@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.4da4af45f718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484001824
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/mint-artwork/default.nix b/pkgs/desktops/cinnamon/mint-artwork/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mint-artwork";
> +  version = "1.4.3";
> +
> +  src = fetchurl {
> +    url = "http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${version}.tar.xz";
> +    sha256 = "126asxpg722qfg2wkwcr7bhsplchq3jn6bkdwf1scpc5za8dd62j";
> +  };

you need to add `glib` to `nativeBuildInputs`. This is because there's a setup-hook that moves glib schemas to share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas
