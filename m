From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: fix build on darwin
Date: Fri, 02 Dec 2022 04:49:38 +0000
Message-ID: <204003.rc1037783690@nixpkgs.nixlore.dev>
In-Reply-To: <204003.patch.7363bec14af0@nixpkgs.nixlore.dev>
References: <204003@nixpkgs.nixlore.dev> <204003.patch.7363bec14af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204003#discussion_r1037783690
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
> @@ -92,6 +92,10 @@ stdenv.mkDerivation rec {
>      patchShebangs scripts/meson_post_install.py scripts/test.sh
>    '';
>  
> +  preConfigure = ''
> +    export GETTEXT_DIR="${gettext}/lib"

Looking at https://github.com/danigm/gettext-rs/blob/61938b9f5f1d3bdc31f9839f53fabe5ccf136a78/gettext-sys/build.rs#L89-L115, this will produce incorrect directories.

Possibly it works by accident?
