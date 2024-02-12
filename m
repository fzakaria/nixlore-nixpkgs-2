From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirbuster: init at 1.0-RC1
Date: Mon, 12 Feb 2024 08:03:31 +0000
Message-ID: <184779.rc1485837235@nixpkgs.nixlore.dev>
In-Reply-To: <184779.r1874685528@nixpkgs.nixlore.dev>
References: <184779@nixpkgs.nixlore.dev> <184779.r1874685528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184779#discussion_r1485837235
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dirbuster/default.nix b/pkgs/tools/security/dirbuster/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +in
> +stdenvNoCC.mkDerivation rec {
> +  pname = name;
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/dirbuster/DirBuster%20Source/${version}/DirBuster-${version}-src.tar.bz2";
> +    sha256 = "0p210fp6rbfzvf8a03kmcizbg6f22z621808094dgdpl8d1fj578";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
