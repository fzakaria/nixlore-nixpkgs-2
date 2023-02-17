From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsndfile: enable MP3 support, fix sndfile-play, 1.1.0 -> 1.2.0
Date: Fri, 17 Feb 2023 17:09:23 +0000
Message-ID: <216507.rc1110094021@nixpkgs.nixlore.dev>
In-Reply-To: <216507.patch.15b78e83f092@nixpkgs.nixlore.dev>
References: <216507@nixpkgs.nixlore.dev> <216507.patch.15b78e83f092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216507#discussion_r1110094021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -14,29 +14,32 @@
> [...]
>  stdenv.mkDerivation rec {
> -  pname = "mpg123";
> +  pname = "${lib.optionalString libOnly "lib"}mpg123";
>    version = "1.31.2";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
> +    url = "mirror://sourceforge/mpg123/mpg123-${version}.tar.bz2";

That's exactly why pname should not be used in download URLs.
