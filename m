From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmp: 4.1.0 -> 4.2.0
Date: Sat, 17 Jun 2023 06:58:05 +0000
Message-ID: <238164.rc1232981719@nixpkgs.nixlore.dev>
In-Reply-To: <238164.patch.a0bc94754019@nixpkgs.nixlore.dev>
References: <238164@nixpkgs.nixlore.dev> <238164.patch.a0bc94754019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238164#discussion_r1232981719
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/xmp/default.nix b/pkgs/applications/audio/xmp/default.nix
> @@ -1,15 +1,17 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "17i8fc7x7yn3z1x963xp9iv108gxfakxmdgmpv3mlm438w3n3g8x";
> +  src = fetchFromGitHub {
> +    owner = "libxmp";
> +    repo = "xmp-cli";
> +    rev = "${pname}-${version}";
> +    sha256 = "sha256-037k1rFjGR6XFtr08bzs4zVz+GyUGuuutuWFlNEuATA=";

```suggestion
    hash = "sha256-037k1rFjGR6XFtr08bzs4zVz+GyUGuuutuWFlNEuATA=";
```
It's a bit of detail, but hash is preferred over sha256.
It looks fine except for this.
